#== Shema Information
#
#Table name: comments
#
#id         :integer                  not null,primary key
#post_id    :integer                  
#body       :text
#created_at :datetime                 not null
#update_at  :datetime                 not null
#

class Comment < ApplicationRecord
    belongs_to :post
    belongs_to :user
    validates_presence_of :post_id
    validates_presence_of :body
  end