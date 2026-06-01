class SessionsController < ApplicationController

  def new
  end

  def create
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      login_user(user, remember_me: params[:remember_me] == "1")
      flash[:success] = "Bienvenue #{user.first_name} !"
      redirect_to root_path
    else
      flash.now[:danger] = "Email ou mot de passe incorrect."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    logout_user
    flash[:success] = "Vous êtes déconnecté."
    redirect_to root_path
  end

end
