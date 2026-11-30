=begin

Lesli

Copyright (c) 2025, Lesli Technologies, S. A.

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program. If not, see http://www.gnu.org/licenses/.

Lesli · Ruby on Rails SaaS Development Framework.

Made with ♥ by LesliTech
Building a better future, one line of code at a time.

@contact  hello@lesli.tech
@website  https://www.lesli.tech
@license  GPLv3 http://www.gnu.org/licenses/gpl-3.0.en.html

// · ~·~     ~·~     ~·~     ~·~     ~·~     ~·~     ~·~     ~·~     ~·~
// · 
=end

module Lesli
    class ApplicationLesliController < ApplicationController        

        include Lesli::RequesterInterface
        include Lesli::ResponderInterface
        include Lesli::CustomizationInterface
        include LesliAudit::LoggerInterface if defined?(LesliAudit)
        include LesliShield::SecurityInterface if defined?(LesliShield)

        # Controllers from isolated engines inherit this controller, but Rails
        # does not automatically expose Lesli's helpers to their views.
        helper Lesli::Engine.helpers

        protect_from_forgery with: :exception

        around_action :set_privileges if defined?(LesliShield)
        before_action :authenticate_request if defined?(LesliShield)
        before_action :authorize_request if defined?(LesliShield)
        before_action :set_customizer
        before_action :set_requester
        before_action :set_timezone
        before_action :set_locale 
        before_action :load_account_logo
        before_action :load_notifications
        before_action :load_announcements
        after_action :log_requests if defined?(LesliAudit)

        layout "lesli/layouts/application-lesli"

        # Rescue from "ParameterMissing" when using required params in controllers
        rescue_from ActionController::ParameterMissing do |_e|
            respond_with_error("Missing params")
        end

        def log(payload)
            payload[:engine] = self.class.module_parent
            payload[:source] = self.class.name
            payload[:action] = action_name
            payload[:session_id] = session[:user_session_id]
            current_user.log(**payload)
        end

        private

        def load_account_logo
            return unless request.format.html? && !turbo_frame_request?
            return unless respond_to?(:current_user, true) && current_user

            logo = current_user.account.logo
            @lesli_account_logo_url = main_app.rails_blob_path(logo, only_path: true) if logo.attached?
        end

        def load_notifications
            @lesli[:notifications] = 0
            return unless request.format.html? && !turbo_frame_request?
            return unless respond_to?(:current_user, true) && current_user

            @lesli[:notifications] = Lesli::Courier.new(:lesli_bell, 0)
                .from(:notification_service, current_user)
                .call(:count)
        end

        def load_announcements
            @lesli_announcements = []
            @lesli_announcements_enabled = false
            return unless request.format.html? && !turbo_frame_request?
            return unless respond_to?(:current_user, true) && current_user

            announcements = Lesli::Courier.new(:LesliBell)
                .from(:announcement_service, current_user)
                .call(:list, path: request.path)
            return unless announcements

            @lesli_announcements_enabled = true
            @lesli_announcements = announcements.to_a
        end
    end
end
