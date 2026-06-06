class PostsController < ApplicationController
  # your code goes here

  # /posts
  def index
    @posts = Post.all
  end

  # /posts/:id
  def show
    postId = params[:id]
    if PostsHelper.isValidPostId(postId)
      @post = Post.find(postId)
    else
      render plain: "Invalid post id", status: :bad_request
    end
  end

  # /posts/new
  def new
    @post = Post.new
  end

  # POST /posts
  def create
    @post = Post.new(post_params)

    if @post.save
      redirect_to @post
    else
      render :new, status: :unprocessable_content
    end
  end

  # /posts/:id/edit
  def edit
    postId = params[:id]
    if PostsHelper.isValidPostId(postId)
      @post = Post.find(postId)
    else
      render plain: "Invalid post id", status: :bad_request
    end
  end

  # PATCH or PUT /posts/:id
  def update
    postId = params[:id]
    if PostsHelper.isValidPostId(postId)
      @post = Post.find(postId)
      post_params = params.require(:post).permit(:title, :content)
      if @post.update(post_params)
        redirect_to @post
      else
        render :edit, status: :unprocessable_entity
      end
    else
      render plain: "Invalid post id", status: :bad_request
    end
  end

  # DELETE /posts/:id
  def destroy
    postId = params[:id]
    if PostsHelper.isValidPostId(postId)
      @post = Post.find(postId)
      @post.destroy
      redirect_to posts_path
    else
      render plain: "Invalid post id", status: :bad_request
    end
  end

  private
  def post_params
    params.require(:post).permit(:title, :content)
  end
end
