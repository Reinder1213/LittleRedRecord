defmodule LittleRedRecord.Repo.Migrations.CreateAlbums do
  use Ecto.Migration

  def change do
    create table(:albums, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :title, :string
      add :artist, :string
      add :year, :integer
      add :notes, :text
      add :is_wishlist, :boolean, default: false, null: false
      add :collection_id, references(:collections, on_delete: :nothing, type: :binary_id)

      timestamps(type: :utc_datetime)
    end

    create index(:albums, [:collection_id])
  end
end
