defmodule LittleRedRecord.Repo.Migrations.UpdateAlbumsAddArtistReference do
  use Ecto.Migration

  def change do
    alter table(:albums) do
      add :artist_id, references(:artists, type: :uuid, on_delete: :restrict), null: false
    end

    create index(:albums, [:artist_id])
  end
end
