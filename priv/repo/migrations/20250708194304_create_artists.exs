defmodule LittleRedRecord.Repo.Migrations.CreateArtists do
  use Ecto.Migration

  def change do
    create table(:artists, primary_key: false) do
      add :id, :uuid, primary_key: true
      add :name, :string, null: false
      add :collection_id, references(:collections, type: :uuid, on_delete: :delete_all), null: false

      timestamps(type: :utc_datetime)
    end

    create index(:artists, [:collection_id])
    create unique_index(:artists, [:name, :collection_id], name: :artists_name_collection_id_index)
  end
end
