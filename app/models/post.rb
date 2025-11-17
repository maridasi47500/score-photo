require "whatlanguage"
class Post < ApplicationRecord
  belongs_to :spokenlanguage
  belongs_to :country
  belongs_to :piece
  belongs_to :user
  before_save do
    #wl = WhatLanguage.new(:all)
    wl = WhatLanguage.new(:english, :german, :french)
    self.spokenlanguage_id = Spokenlanguage.find_or_create_by(name: wl.language(self.content)).id
  end
end
