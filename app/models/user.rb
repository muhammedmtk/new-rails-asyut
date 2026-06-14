class User < ApplicationRecord
has_many :posts, foreign_key: 'user_id', dependent: :destroy
has_many :editors, through: :posts
end