import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'client_model.dart';
import 'database_helper.dart';

final clientListProvider = StateNotifierProvider<ClientNotifier, AsyncValue<List<Client>>>((ref) {
  return ClientNotifier();
});

class ClientNotifier extends StateNotifier<AsyncValue<List<Client>>> {
  ClientNotifier() : super(const AsyncValue.loading()) {
    loadClients();
  }

  Future<void> loadClients() async {
    state = const AsyncValue.loading();
    try {
      final clients = await DatabaseHelper.instance.getAllClients();
      state = AsyncValue.data(clients);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> addClient(Client client) async {
    try {
      await DatabaseHelper.instance.createClient(client);
      await loadClients();
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> updateClient(Client client) async {
    try {
      await DatabaseHelper.instance.updateClient(client);
      await loadClients();
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> deleteClient(int id) async {
    try {
      await DatabaseHelper.instance.deleteClient(id);
      await loadClients();
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}
