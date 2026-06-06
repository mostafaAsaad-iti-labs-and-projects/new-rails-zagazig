module PostsHelper
  def self.isValidPostId(postId)
    postId.to_i.to_s == postId && postId.to_i > 0
  end
end
