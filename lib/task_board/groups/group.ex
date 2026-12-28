defmodule TaskBoard.Groups.Group do
  use Ecto.Schema
  import Ecto.Changeset

  schema "groups" do
    field :name, :string
    field :slug, :string
    has_many :tasks, TaskBoard.Groups.Task

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(group, attrs) do
    group
    |> cast(attrs, [:name])
    |> validate_required([:name])
    |> validate_length(:name, min: 3, max: 25, message: "must be between 3 and 25 characters")
    |> validate_format(:name, ~r/^(?=.*[A-Za-z])[A-Za-z0-9 _\-@~#^]+$/, message: "contains invalid characters")
    |> add_slug()
  end

  defp add_slug(changeset) do
    slug =
      case get_change(changeset, :name) do
        nil -> nil
        name -> String.downcase(name)
                |> String.split(~r/[ _\-@~#^]/, trim: true)
                |> Enum.join("-")
      end

    put_change(changeset, :slug, slug)
  end
end
