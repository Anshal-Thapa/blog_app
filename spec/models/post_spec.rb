require "rails_helper"

RSpec.describe Post, type: :model do
    it "is valid with title and body" do
      post = Post.new(title: "Valid Title", body: "Valid Content.")
      expect(post).to be_valid
    end

    it "is invalid without a title" do
      post = Post.new(body: "Body without a title.")
      expect(post).not_to be_valid
      expect(post.errors[:title]).to include("can't be blank")
    end

    it "is invalid without content" do
      post = Post.new(title: "Title without content")
      expect(post).not_to be_valid
      expect(post.errors[:body]).to include("can't be blank")
    end

    it "is invalid with title shorter than 3 characters" do
      post = Post.new(title: "Sh", body: "Body with short title.")
      expect(post).not_to be_valid
      expect(post.errors[:title]).to include("is too short (minimum is 3 characters)")
    end

    it "contains many comments" do
      post = Post.create!(title: "Post with comments", body: "This post has comments.")
      post.comments.create!(author: "Saugat", body: "This is the first comment.")
      post.comments.create!(author: "Suyash", body: "Crazyyyy!")
      expect(post.comments.count).to eq(2)
    end
end
