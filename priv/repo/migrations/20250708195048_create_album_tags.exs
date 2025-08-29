defmodule LittleRedRecord.Repo.Migrations.CreateAlbumTags do
  use Ecto.Migration

  def change do
    create table(:album_tags, primary_key: false) do
      add :id, :uuid, primary_key: true
      add :album_id, references(:albums, type: :uuid, on_delete: :delete_all), null: false
      add :tag_id, references(:tags, type: :uuid, on_delete: :delete_all), null: false

      timestamps(type: :utc_datetime)
    end

    create index(:album_tags, [:album_id])
    create index(:album_tags, [:tag_id])
    create unique_index(:album_tags, [:album_id, :tag_id], name: :album_tags_album_id_tag_id_index)
  end
end
