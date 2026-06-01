class UsersController < ApplicationController

  def show
    @user = User.find(params[:id])
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      login_user(@user, remember_me: params[:remember_me] == "1")
      flash[:success] = "Compte créé ! Bienvenue #{@user.first_name} !"
      redirect_to root_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:first_name, :last_name, :email, :age, :description, :password, :password_confirmation)
  end

end
