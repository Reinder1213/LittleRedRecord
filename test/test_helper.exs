ExUnit.start()
Faker.start()

# Import the factory for all tests
defmodule LittleRedRecord.DataCase do
  use ExUnit.CaseTemplate
  using do
    quote do
      import LittleRedRecord.Factory
    end
  end
end
