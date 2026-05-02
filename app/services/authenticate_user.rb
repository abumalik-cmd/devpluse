class AuthenticateUser
  def initialize(email, password)
    @email = email.to_s.downcase.strip
    @password = password
  end

  def call
    user = User.find_by(email: @email)
    return nil if user.blank? || !user.authenticate(@password)

    user
  end
end
