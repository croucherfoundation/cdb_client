class School
  include Her::JsonApi::Model

  use_api CDB
  collection_path "/api/schools"
  primary_key :id

  include_root_in_json true
  parse_root_in_json false

  class << self
    def active
      where(lifecycle: 'active')
    end

    def search(query)
      all(q: query)
    end

    def for_selection
      active.sort_by { |school| school.name.to_s }.map { |school| [school.name, school.id] }
    end
  end
end
