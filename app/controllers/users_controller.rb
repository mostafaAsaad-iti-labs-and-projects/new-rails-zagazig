class UsersController < ApplicationController
  def index
    @users = [{ "name": 'Mostafa'}, {  "name": 'Mostafa' }, { "name": 'Mostafa  ' }]
  end
end
