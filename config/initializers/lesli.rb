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

Lesli.configure do |config|


    # Enable or disable demo mode.
    config.demo = false

    
    # Installation identifier
    config.instance = "Lesli"


    # Provides organization details displayed throughout the system.
    config.company = {
        name: "Lesli",
        logo: "lesli_assets/brand/app-logo.svg",
        email: "hello@lesli.tech",
        tagline: "The Open-Source SaaS Development Framework for Ruby on Rails."
    }


    # Define time zone, week start day, and custom date/time formats.
    config.datetime = {
        :time_zone => "America/Guatemala",
        :start_week_on => "monday",
        :formats => {
            :date => "%d/%m/%Y",
            :time => "%H:%M",
            :date_time => "%d/%m/%Y %H:%M",
            :date_words => "%A, %B %d, %Y",
            :date_time_words => "%A, %B %d, %Y, %H:%M",         # 24 hours datetime in words format (default)
            :date_time_words_pm => "%A, %B %d, %Y, %I:%M %p",   # 12 hours datetime in words format
            :date_time_words_day => "%A, %B %d, %Y, %H:%M",     # 24 hours datetime in words format (default)
        }
    }


    # Customize the color palette and layout.
    config.theme = {
        color_primary: "#245F93",
        color_sidebar: "#ffffff",
        color_header: "transparent",
        color_footer: "transparent",
        color_background: "#eef2f6",
        color_sidebar_hover: "#E3EEF6"
    }


    #
    config.layout = {
        tasks: true,
        profile: true,
        notifications: true
    }


    # Customize system-wide security behavior.
    config.security = {
        # Default password for non-production environments
        password: "Test123!", 
        enable_debug: false,
        enable_becoming: false,
        enable_login_otp: true,
        enable_login_link: true,
        allow_multiaccount: true,
        allow_registration: true
    }

    config.babel = {
        allow_web_deploy: true,
        locales: {
            :en => "English",       # English
            :es => "Español",       # Español/Spanish
            # :de => "Deutsch",       # Deutsch/German
            # :pl => "Polski",        # Polski/Polish/Poland
            # :nl => "Dutch",         # Dutch/Nederlands/Netherlands
            # :uk => "украї́нська",    # украї́нська/Ukrainian
            # :sr => "Српски",        # Српски/Srpski/Serbian
            # :it => "Italiano",      # Italiano/Italian
            # :hr => "Hrvatski",      # Hrvatski/Croatian
            # :fr => "Français",      # French
            # :pt => "Português",     # Portuguese
            # :tr => "Türkçe",        # Turkish
            # :ro => "Română",        # Romanian
            # :bg => "български"      # Bulgarian
        }
    }

    # Shield module configuration
    config.shield = {
        path_after_login: defined?(LesliDashboard) ? "/dashboard" : "/",
        default_role: "guest",

        # Optional legal acceptance for public registration. The host owns the
        # documents and must provide both URLs and versions when enabled.
        require_terms_acceptance: false,
        terms_url: nil,
        terms_version: nil,
        privacy_url: nil,
        privacy_version: nil,

        # Invitations verify ownership of the recipient's email address. The
        # invited user does not exist until the signed link is accepted.
        invitation_expiration: 7.days
    }


    # Audit module configuration
    config.audit = {
        prefix: 'LA',
        enable_logs: true,
        enable_journals: true,
        enable_analytics: true,
        analytics_retention_days: 400,
        traffic_retention_days: 400,
        audit_retention_days: nil
    }


    # Mailer module configuration
    config.mailer = {
        templates: "lesli_assets/emails",
        name: "Lesli",
        # A logical Rails image path or an absolute public URL.
        logo_url: "https://cdn.lesli.tech/leslicloud/brand/app-logo.png",
        website_url: "https://www.lesli.dev",
        # Use absolute HTTP(S) URLs. Empty hashes hide these optional sections.
        social_links: {
            facebook: "https://www.facebook.com/LesliTech",
            x: "https://x.com/LesliTech",
            instagram: "https://www.instagram.com/LesliTech",
            linkedin: "https://www.linkedin.com/company/leslitech/"
        },
        store_links: {
            app_store: "https://apps.apple.com/us/app/lesli/id1595893730",
            google_play: "https://play.google.com/store/apps"
        }
    }


    # Support module configuration
    config.support = {
        prefix: 'LS'
    }
end
