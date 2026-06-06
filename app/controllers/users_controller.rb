class UsersController < ApplicationController
  
  # /users
  def index
    @users = User.all
  end

  # /users/:id
  def show
    userId = params[:id]
    if UsersHelper.isValidUserId(userId)
      @user = User.find(userId)
    else
      render plain: "Invalid user id", status: :bad_request
    end
  end

  # /users/new
  def new
    @user = User.new
  end

  # POST /users
  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to @user
    else
      render :new, status: :unprocessable_entity
    end
  end

  # /users/:id/edit
  def edit
    userId = params[:id]
    if UsersHelper.isValidUserId(userId)
      @user = User.find(userId)
    else
      render plain: "Invalid user id", status: :bad_request
    end
  end

  # PATCH /users/:id
  def update
    userId = params[:id]
    if UsersHelper.isValidUserId(userId)
      @user = User.find(userId)
      if @user.update(user_params)
        redirect_to @user
      else
        render :edit, status: :unprocessable_entity
      end
    else
      render plain: "Invalid user id", status: :bad_request
    end
  end

  # DELETE /users/:id
  def destroy
    userId = params[:id]
    if UsersHelper.isValidUserId(userId)
      @user = User.find(userId)
      @user.destroy
      redirect_to users_path
    else
      render plain: "Invalid user id", status: :bad_request
    end
  end

  private
  def user_params
    params.require(:user).permit(:name, :dob, :email, :phone_number)
  end

end