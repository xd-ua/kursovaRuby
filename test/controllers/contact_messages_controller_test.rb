require "test_helper"

class ContactMessagesControllerTest < ActionDispatch::IntegrationTest
  test "форма відкривається" do
    get contact_path
    assert_response :success
  end

  test "коректне повідомлення зберігається" do
    assert_difference "ContactMessage.count", 1 do
      post contact_path, params: { contact_message: {
        name: "Олег", email: "oleg@example.com", body: "Хочу дізнатися про доставку"
      } }
    end
    assert_redirected_to root_path
  end

  test "некоректне повідомлення не зберігається" do
    assert_no_difference "ContactMessage.count" do
      post contact_path, params: { contact_message: { name: "", email: "x", body: "ok" } }
    end
    assert_response :unprocessable_entity
  end
end
