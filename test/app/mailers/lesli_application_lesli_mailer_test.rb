# frozen_string_literal: true

require "test_helper"

module Lesli
    class ApplicationLesliMailerTest < ActionMailer::TestCase
        test "builds absolute URLs from Action Mailer configuration" do
            with_default_url_options(
                host: "accounts.example.com",
                protocol: :https,
                port: 8443
            ) do
                url = ApplicationLesliMailer.new.build_url(
                    "/welcome",
                    token: "token with spaces"
                )

                assert_equal(
                    "https://accounts.example.com:8443/welcome?token=token+with+spaces",
                    url
                )
            end
        end

        test "uses HTTP when no protocol is configured" do
            with_default_url_options(host: "example.com") do
                assert_equal(
                    "http://example.com/",
                    ApplicationLesliMailer.new.build_url("/")
                )
            end
        end

        test "raises a useful error when the host is missing" do
            with_default_url_options({}) do
                error = assert_raises(ArgumentError) do
                    ApplicationLesliMailer.new.build_url("/")
                end

                assert_includes error.message, "default_url_options[:host]"
            end
        end

        test "exposes the default Lesli email identity without an account" do
            with_default_url_options(host: "example.com") do
                mailer = ApplicationLesliMailer.new
                mailer.send(:build_app_from_params, {})
                branding = mailer.instance_variable_get(:@app).fetch(:mailer)

                assert_equal "Lesli", branding[:name]
                assert_equal "https://www.lesli.dev", branding[:website_url]
                assert_match %r{\Ahttps://}, branding[:logo_url]
                assert branding[:social_links].any?
                assert branding[:store_links].any?
                refute branding.key?(:templates)
            end
        end

        test "host email identity permits disabling optional links without changing account data" do
            original_config = Lesli.config.mailer
            Lesli.config.mailer = original_config.merge(
                name: "Hola.gt",
                logo_url: "https://hola.gt/images/email-logo.png",
                website_url: "https://hola.gt",
                social_links: {},
                store_links: {}
            )

            with_default_url_options(host: "accounts.example.com", protocol: :https) do
                account = Struct.new(:id, :name).new(123, "Customer account")
                user = Struct.new(:account).new(account)
                mailer = ApplicationLesliMailer.new
                mailer.send(:build_app_from_params, user: user)
                app = mailer.instance_variable_get(:@app)

                assert_equal "Hola.gt", app[:mailer][:name]
                assert_equal "https://hola.gt/images/email-logo.png", app[:mailer][:logo_url]
                assert_equal "https://hola.gt", app[:mailer][:website_url]
                assert_empty app[:mailer][:social_links]
                assert_empty app[:mailer][:store_links]
                assert_equal "Customer account", app[:company][:name]
                assert_equal "https://accounts.example.com/", app[:host]
            end
        ensure
            Lesli.config.mailer = original_config
        end

        test "resolves a logical logo through the Rails pipeline without mutating configuration" do
            original_config = Lesli.config.mailer
            Lesli.config.mailer = original_config.merge(logo_url: "lesli/lesli-logo.svg")

            with_default_url_options(host: "accounts.example.com", protocol: :https, port: 8443) do
                mailer = ApplicationLesliMailer.new
                mailer.send(:build_app_from_params, {})
                logo = mailer.instance_variable_get(:@app).dig(:mailer, :logo_url)

                assert_match %r{\Ahttps://accounts.example.com:8443/assets/lesli/lesli-logo-[a-f0-9]+\.svg\z}, logo
                assert_equal "lesli/lesli-logo.svg", Lesli.config.mailer[:logo_url]
            end
        ensure
            Lesli.config.mailer = original_config
        end

        test "makes root-relative public logos absolute without adding a digest" do
            original_config = Lesli.config.mailer
            Lesli.config.mailer = original_config.merge(logo_url: "/images/email-logo.png")

            with_default_url_options(host: "example.com", protocol: :https) do
                mailer = ApplicationLesliMailer.new
                mailer.send(:build_app_from_params, {})

                assert_equal "https://example.com/images/email-logo.png",
                    mailer.instance_variable_get(:@app).dig(:mailer, :logo_url)
            end
        ensure
            Lesli.config.mailer = original_config
        end

        private

        def with_default_url_options(options)
            original_options = Rails.application.config.action_mailer.default_url_options
            Rails.application.config.action_mailer.default_url_options = options
            yield
        ensure
            Rails.application.config.action_mailer.default_url_options = original_options
        end
    end
end
