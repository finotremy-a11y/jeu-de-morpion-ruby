class BoardCase
  attr_accessor :position, :content

  def initialize(position)
    @position = position   # "A1", "B2", etc.
    @content  = " "        # vide au départ
  end
end