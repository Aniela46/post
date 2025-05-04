class CommentsController < ApplicationController
  def new
    @comment = Comment.new
    # Si los comentarios están anidados bajo posts, podrías necesitar:
    # @post = Post.find(params[:post_id])
    # @comment = @post.comments.new
  end

  def create
    @comment = Comment.new(comment_params)
    if @comment.save
      # Redirigir a la página del post al que pertenece el comentario, o a la lista de comentarios, etc.
      redirect_to @comment.post, notice: 'Comentario creado exitosamente.'
    else
      # Si la validación falla, volvemos a mostrar el formulario con los errores
      render :new, status: :unprocessable_entity
    end
  end

  def indice
     # Si los comentarios están asociados a un post:
     @post = Post.find(params[:post_id]) # Asegúrate de que la ruta proporcione el post_id
     @comment = @post.comments
     # Si son comentarios generales:
     # @comments = Comment.all
   end
 end

  private

  def comment_params
    # Asegúrate de permitir los atributos que necesitas para tu modelo Comment,
    # incluyendo :body y :post_id (si los comentarios están anidados)
    params.require(:comment).permit(:body, :post_id)
  end
