class Genre < ApplicationRecord
	has_many :characterizations, dependent: :destroy
	has_many :genres, through: :characterizations
	
	validates :name, presence: true, uniqueness: true

end
