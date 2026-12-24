defmodule TaskBoardWeb.GroupLive.Show do
  use TaskBoardWeb, :live_view

  alias TaskBoard.Groups

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Group {@group.id}
        <:subtitle>This is a group record from your database.</:subtitle>
        <:actions>
          <.button navigate={~p"/groups"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/groups/#{@group}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit group
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Name">{@group.name}</:item>
        <:item title="Slug">{@group.slug}</:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Group")
     |> assign(:group, Groups.get_group!(id))}
  end
end
