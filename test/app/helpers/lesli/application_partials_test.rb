require "test_helper"
require "action_view/testing/resolvers"

module Lesli
    class ApplicationPartialsTest < LesliTesting::ViewTester
        setup do
            def view.navigation_allowed?(*)
                true
            end
            def view.navigation_partial
                nil
            end
            def view.application_dashboard_path
                "/dashboard"
            end
            def view.customization_instance_logo_tag(**)
                tag.img(src: "/logo.svg", alt: "Brand")
            end
            def view.current_page?(path)
                path == lesli.apps_path
            end
        end

        test "header integration supplies branding and available actions" do
            @lesli = { notifications: 105 }
            render partial: "lesli/partials/application-lesli-header"

            assert_select '.lesli-application-header-logo-link[href="/dashboard"] img[alt="Brand"]'
            assert_select 'a[aria-current="page"]', count: 1
            assert_select ".lesli-application-header-navigation", count: 0
            if defined?(LesliBell)
                assert_select ".lesli-application-header-count", text: "99+"
            end
            if defined?(LesliShield)
                assert_select "a[href=?][data-turbo-method=delete][data-turbo-frame=_top]", view.main_app.destroy_user_session_path
            end
        end

        test "host links appear before the standard header actions" do
            view.lookup_context.prepend_view_paths([ActionView::FixtureResolver.new(
                "lesli/partials/_header_actions.html.erb" => '<%= link_to "Reports", "/reports" %>'
            )])

            render partial: "lesli/partials/application-lesli-header"

            assert_select ".lesli-application-header-actions" do
                assert_select 'a:first-child[href="/reports"]', text: "Reports"
                assert_select "a[href=?]", view.lesli.apps_path, count: 1
            end
        end

        test "flash integration renders and discards messages while keeping the Turbo target" do
            messages = ActionDispatch::Flash::FlashHash.new
            messages[:notice] = "Saved"
            view.define_singleton_method(:flash) { messages }

            render partial: "lesli/partials/application-lesli-notifications"

            assert_select "#application-lesli-notifications .is-success", text: "Saved"
            assert_nil messages.to_session_value
        end
    end
end
