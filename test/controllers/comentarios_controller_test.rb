require "test_helper"

class ComentariosControllerTest < ActionDispatch::IntegrationTest
  test "should get índice" do
    get comentarios_índice_url
    assert_response :success
  end
end
