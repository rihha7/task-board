defmodule TaskBoardWeb.PageController do
  use TaskBoardWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
