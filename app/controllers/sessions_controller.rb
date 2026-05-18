class SessionsController < ApplicationController
  def new
    redirect_to conversions_path if logged_in?
  end

  def create
    user = User.find_by(email: session_params[:email].to_s.downcase.strip)

    if user&.authenticate(session_params[:password])
      session[:user_id] = user.id
      redirect_to conversions_path, notice: "Login realizado com sucesso."
    else
      flash.now[:alert] = "E-mail ou senha invalidos."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session
    redirect_to login_path, notice: "Logout realizado com sucesso."
  end

  private

  def session_params
    params.require(:session).permit(:email, :password)
  end
end
