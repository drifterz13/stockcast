class SessionsController < ApplicationController
  allow_unauthenticated_access only: %i[ new create ]
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to login_url, alert: "Try again later." }

  def new
  end

  def create
    respond_to do |format|
      if user = User.authenticate_by(params.permit(:email_address, :password))
        start_new_session_for user
        format.html { redirect_to after_authentication_url }
      else
        format.html
        format.turbo_stream do
          render turbo_stream: turbo_stream.update(
            "login_form",
            partial: "login_form",
            locals: { errors: { message: "Invalid email address or password" } },
          )
        end
        # redirect_to login_path, alert: "Try another email address or password."
      end
    end
  end

  def destroy
    terminate_session
    redirect_to login_path
  end
end
