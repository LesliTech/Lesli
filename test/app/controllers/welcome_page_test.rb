require "test_helper"

module Lesli
    class WelcomePageTest < ActionController::TestCase
        include Devise::Test::ControllerHelpers if defined?(Devise)
        tests AboutsController

        setup do
            @routes = ActionDispatch::Routing::RouteSet.new
            @routes.draw { get "/welcome", to: "lesli/abouts#welcome" }
        end

        test "renders the default welcome message" do
            get :welcome
            assert_response :success
            assert_select "h1#welcome-title", text: "Build better business software with Rails."
            assert_match "Your Lesli application is ready.", response.body
        end

        test "public branding comes from the initializer without an account" do
            previous_company = Lesli.config.company
            Lesli.config.company = previous_company.merge(name: "Hola", logo: "/images/hola.svg")

            get :welcome

            assert_response :success
            assert_select '.welcome-brand img[src="/images/hola.svg"][alt="Hola"]'
        ensure
            Lesli.config.company = previous_company
        end
    end
end
