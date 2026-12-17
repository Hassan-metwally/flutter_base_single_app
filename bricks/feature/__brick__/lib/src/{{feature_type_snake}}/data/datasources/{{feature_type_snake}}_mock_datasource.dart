import '../../../../../../core/core.dart';
{{#with_add}}
import '../../domain/usecases/{{add_snake}}_{{entity_name.snakeCase()}}_usecase.dart';
{{/with_add}}
{{^with_add}}
{{#with_update}}
import '../../domain/usecases/{{add_snake}}_{{entity_name.snakeCase()}}_usecase.dart';
{{/with_update}}
{{^with_update}}
{{#with_upsert}}
import '../../domain/usecases/{{add_snake}}_{{entity_name.snakeCase()}}_usecase.dart';
{{/with_upsert}}
{{/with_update}}
{{/with_add}}
{{#get_paginated_data}}
import '../../domain/usecases/{{get_snake}}_{{feature_name.snakeCase()}}_usecase.dart';
{{/get_paginated_data}}
{{#with_toggle_status}}
import '../../domain/usecases/{{toggle_snake}}_{{entity_name.snakeCase()}}_status_usecase.dart';
{{/with_toggle_status}}
{{#with_show}}
import '../models/{{api_model_type_snake}}_details_model.dart';
{{/with_show}}
import '../models/{{api_model_type_snake}}_model.dart';
import '{{feature_type_snake}}_datasource.dart';

// @Injectable(as: {{feature_type_pascal}}Datasource)
class {{feature_type_pascal}}MockDatasource extends {{feature_type_pascal}}Datasource {
  static const Duration _delay = Duration(milliseconds: 400);

  {{api_model_type_pascal}}Model _mock{{entity_name.pascalCase()}}(int index) {
    return {{api_model_type_pascal}}Model(
      id: index,
      name: '{{entity_name.pascalCase()}} $index',
      image: AttachmentEntity.fromNetwork(
        url: index.isEven
            ? 'https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&w=800&h=400&q=80'
            : 'https://images.unsplash.com/photo-1619566636858-adf3ef46400b?auto=format&fit=crop&w=800&h=400&q=80',
      ),
    );
  }

  {{#with_show}}
  {{api_model_type_pascal}}DetailsModel _mock{{entity_name.pascalCase()}}Details(int id) {
    final base = _mock{{entity_name.pascalCase()}}(id);
    return {{api_model_type_pascal}}DetailsModel(
      id: base.id,
      name: base.name,
      image: base.image,
      description: 'Mock description for {{entity_name.snakeCase()}} $id',
    );
  }
  {{/with_show}}

  {{#with_add}}
  @override
  Future<{{api_model_type_pascal}}Model> {{add_camel}}{{entity_name.pascalCase()}}({{upsert_pascal}}{{entity_name.pascalCase()}}Params params) async {
    await Future<void>.delayed(_delay);
    return {{api_model_type_pascal}}Model(
      id: params.id ?? DateTime.now().millisecondsSinceEpoch,
      name: params.name.text.isEmpty ? 'Mock {{entity_name.pascalCase()}}' : params.name.text,
      image: params.imageController.value ??
          AttachmentEntity.fromNetwork(
            url: 'https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&w=800&h=400&q=80',
          ),
    );
  }
  {{/with_add}}
  {{^with_add}}
  {{#with_upsert}}
  @override
  Future<{{api_model_type_pascal}}Model> {{add_camel}}{{entity_name.pascalCase()}}({{upsert_pascal}}{{entity_name.pascalCase()}}Params params) async {
    await Future<void>.delayed(_delay);
    return {{api_model_type_pascal}}Model(
      id: params.id ?? DateTime.now().millisecondsSinceEpoch,
      name: params.name.text.isEmpty ? 'Mock {{entity_name.pascalCase()}}' : params.name.text,
      image: params.imageController.value ??
          AttachmentEntity.fromNetwork(
            url: 'https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&w=800&h=400&q=80',
          ),
    );
  }
  {{/with_upsert}}
  {{/with_add}}

  {{#with_delete}}
  @override
  Future<String> {{delete_camel}}{{entity_name.pascalCase()}}(int id) async {
    await Future<void>.delayed(_delay);
    return '{{entity_name.pascalCase()}} deleted successfully';
  }
  {{/with_delete}}

  {{#with_show}}
  @override
  Future<{{api_model_type_pascal}}DetailsModel> {{show_camel}}{{entity_name.pascalCase()}}Details(int id) async {
    await Future<void>.delayed(_delay);
    return _mock{{entity_name.pascalCase()}}Details(id);
  }
  {{/with_show}}

  {{#get_paginated_data}}
  @override
  Future<ApiPaginatedData<{{api_model_type_pascal}}Model>> {{get_camel}}{{feature_name.pascalCase()}}({{get_pascal}}{{feature_name.pascalCase()}}Params params) async {
    await Future<void>.delayed(_delay);
    return ApiPaginatedData<{{api_model_type_pascal}}Model>(
      items: List.generate(10, (index) => _mock{{entity_name.pascalCase()}}(index + 1 + ((params.page - 1) * 10))),
      pageInfo: PageInfo(
        currentPage: params.page,
        countPerPage: 10,
        totalPages: 3,
        lastPage: 3,
        totalItemsCount: 30,
      ),
    );
  }
  {{/get_paginated_data}}

  {{#get_list_without_pagination}}
  @override
  Future<List<{{api_model_type_pascal}}Model>> {{get_list_without_pagination_camel}}{{feature_name.pascalCase()}}(NoParams params) async {
    await Future<void>.delayed(_delay);
    return List.generate(10, (index) => _mock{{entity_name.pascalCase()}}(index + 1));
  }
  {{/get_list_without_pagination}}

  {{#with_update}}
  @override
  Future<{{api_model_type_pascal}}Model> {{update_camel}}{{entity_name.pascalCase()}}({{upsert_pascal}}{{entity_name.pascalCase()}}Params params) async {
    await Future<void>.delayed(_delay);
    return {{api_model_type_pascal}}Model(
      id: params.id ?? 1,
      name: params.name.text.isEmpty ? 'Updated {{entity_name.pascalCase()}}' : params.name.text,
      image: params.imageController.value ??
          AttachmentEntity.fromNetwork(
            url: 'https://images.unsplash.com/photo-1619566636858-adf3ef46400b?auto=format&fit=crop&w=800&h=400&q=80',
          ),
    );
  }
  {{/with_update}}
  {{^with_update}}
  {{#with_upsert}}
  @override
  Future<{{api_model_type_pascal}}Model> {{update_camel}}{{entity_name.pascalCase()}}({{upsert_pascal}}{{entity_name.pascalCase()}}Params params) async {
    await Future<void>.delayed(_delay);
    return {{api_model_type_pascal}}Model(
      id: params.id ?? 1,
      name: params.name.text.isEmpty ? 'Updated {{entity_name.pascalCase()}}' : params.name.text,
      image: params.imageController.value ??
          AttachmentEntity.fromNetwork(
            url: 'https://images.unsplash.com/photo-1619566636858-adf3ef46400b?auto=format&fit=crop&w=800&h=400&q=80',
          ),
    );
  }
  {{/with_upsert}}
  {{/with_update}}

  {{#with_toggle_status}}
  @override
  Future<String> {{toggle_camel}}{{entity_name.pascalCase()}}Status({{toggle_pascal}}{{entity_name.pascalCase()}}StatusParams params) async {
    await Future<void>.delayed(_delay);
    return '{{entity_name.pascalCase()}} status updated successfully';
  }
  {{/with_toggle_status}}
}
