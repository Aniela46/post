class ApplicationController < ActionController::Base
  def indice 
     # Tu código aquí
    # Por ejemplo:
    @comentarios = Comentario.all
    render 'índice' # Asegúrate de que tienes una vista 'índice.html.erb'
  
  
   # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
    allow_browser versions: :modern
  end
end
