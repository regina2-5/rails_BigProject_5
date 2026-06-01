class ApplicationController < ActionController::Base
  allow_browser versions: :modern

  helper_method :current_user, :logged_in?

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id] || cookies.signed[:user_id])
  end

  def logged_in?
    current_user.present?
  end

  def login_user(user, remember_me: false)
    session[:user_id] = user.id
    if remember_me
      cookies.signed.permanent[:user_id] = user.id
    else
      cookies.delete(:user_id)
    end
  end

  def logout_user
    session[:user_id] = nil
    cookies.delete(:user_id)
  end

  def require_login
    unless logged_in?
      flash[:danger] = "Vous devez être connecté pour accéder à cette page."
      redirect_to login_path
    end
  end
end
