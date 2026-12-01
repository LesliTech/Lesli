require "test_helper"

module Lesli
    class RoleIntegrityTest < ActiveSupport::TestCase
        fixtures :lesli_accounts
        set_fixture_class lesli_accounts: "Lesli::Account"

        setup do
            @account = lesli_accounts(:one)
            @role = @account.roles.create!(name: "Support", active: true)
        end

        test "database rejects duplicate names in the same account without model validation" do
            ["Support", "SUPPORT", "support"].each do |name|
                assert_raises(ActiveRecord::RecordNotUnique) do
                    Role.transaction(requires_new: true) { insert_role(name: name) }
                end
            end
        end

        test "different accounts can use the same role name" do
            role = lesli_accounts(:two).roles.create!(name: "SUPPORT", active: true)
            assert role.persisted?
        end

        test "disabling a role does not free its name" do
            @role.update!(active: false)
            assert_raises(ActiveRecord::RecordNotUnique) do
                Role.transaction(requires_new: true) { insert_role }
            end
        end

        test "deleted roles free their name but cannot be restored over a replacement" do
            @role.update_columns(deleted_at: Time.current)
            replacement = @account.roles.create!(name: "support", active: true)
            assert replacement.persisted?
            assert_raises(ActiveRecord::RecordNotUnique) do
                Role.transaction(requires_new: true) do
                    Role.with_deleted.where(id: @role.id).update_all(deleted_at: nil)
                end
            end
        end

        test "deleted roles can be restored when their name is available" do
            @role.update_columns(deleted_at: Time.current)
            Role.with_deleted.where(id: @role.id).update_all(deleted_at: nil)
            assert Role.exists?(@role.id)
        end

        test "database requires the account and name" do
            [:account_id, :name].each do |column|
                assert_raises(ActiveRecord::NotNullViolation) do
                    Role.transaction(requires_new: true) { insert_role(column => nil) }
                end
            end
        end

        private

        def insert_role(attributes = {})
            Role.insert_all!([{
                account_id: @account.id, name: "Support", active: true,
                created_at: Time.current, updated_at: Time.current
            }.merge(attributes)])
        end
    end
end
