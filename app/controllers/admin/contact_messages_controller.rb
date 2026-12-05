class Admin::ContactMessagesController < Admin::BaseController
  def index
    @messages = ContactMessage.order(created_at: :desc)
  end

  def update
    @message = ContactMessage.find(params[:id])
    @message.update(processed: true)
    redirect_to admin_contact_messages_path, notice: "Повідомлення позначено як оброблене"
  end
end
