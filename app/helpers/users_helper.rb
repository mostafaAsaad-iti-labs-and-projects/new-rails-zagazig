module UsersHelper
  def self.isValidUserId(userId)
    userId.to_i.to_s == userId && userId.to_i > 0
  end
end
