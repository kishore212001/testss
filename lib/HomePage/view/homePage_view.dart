import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import 'package:testss/GlobalComponents/Global_Flag.dart';
import 'package:testss/GlobalComponents/Global_Widgets/Global_Dialog.dart';
import 'package:testss/LocalStorage/client_provider.dart';

import '../../Clients/view/add_view_edit_client_view.dart';

class HomepageView extends ConsumerStatefulWidget {
  const HomepageView({super.key});

  @override
  ConsumerState createState() => _HomepageViewState();
}

class _HomepageViewState extends ConsumerState<HomepageView> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";
  String _statusFilter = "All";
  DateTime? _lastPressedAt;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) async {
          if (didPop) return;

          final now = DateTime.now();
          if (_lastPressedAt == null ||
              now.difference(_lastPressedAt!) > const Duration(seconds: 2)) {
            _lastPressedAt = now;
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Double tap back to exit"),
                duration: Duration(seconds: 2),
              ),
            );
          } else {
            SystemNavigator.pop();
          }
        },
        child: Scaffold(
        backgroundColor: Colors.white,
        floatingActionButton: IconButton(onPressed: (){
          Navigator.push(
              context,MaterialPageRoute(builder: (context)=>const AddClientView()));
        }, icon: Icon(
          Icons.add,color: Colors.orange,size: 30.sp,)),
        appBar: AppBar(
          backgroundColor: Colors.orange,
          automaticallyImplyLeading: false,
          title: Text(
            GlobalFlag.home_Page,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 18.sp,),
          ),
          centerTitle: true,

        ),

        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(12.sp),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          style: GoogleFonts.poppins(fontSize: 14.sp),
                          decoration: InputDecoration(
                            hintText: "Search by client name...",
                            prefixIcon: const Icon(Icons.search, color: Colors.orange),
                            filled: true,
                            fillColor: Colors.grey.shade100,
                            contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 10.sp),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onChanged: (value) {
                            setState(() {
                              _searchQuery = value.toLowerCase();
                            });
                          },
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10.sp),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _statusFilter,
                            dropdownColor: Colors.white,
                            style: GoogleFonts.poppins(color: Colors.black, fontSize: 14.sp),
                            items: ["All", "Pending", "Completed"]
                                .map((status) => DropdownMenuItem(
                                      value: status,
                                      child: Text(status),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                _statusFilter = value!;
                              });
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ref.watch(clientListProvider).when(
                    data: (clients) {
                      if (clients.isEmpty) {
                        return Center(
                          child: Padding(
                            padding: EdgeInsets.all(20.sp),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.people_outline,
                                    size: 50.sp, color: Colors.orange.withAlpha(100)),
                                SizedBox(height: 2.h),
                                Text(
                                  "Your Client List is Empty",
                                  style: GoogleFonts.poppins(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 1.h),
                                Text(
                                  "Start adding your first client by tapping the '+' button below.",
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14.sp,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      final filteredClients = clients.where((client) {
                        final matchesName =
                            client.name.toLowerCase().contains(_searchQuery);
                        final matchesStatus = _statusFilter == "All" ||
                            client.status == _statusFilter;
                        return matchesName && matchesStatus;
                      }).toList();

                      if (filteredClients.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.search_off, size: 50.sp, color: Colors.grey),
                              SizedBox(height: 1.h),
                              Text(
                                "No clients found",
                                style: GoogleFonts.poppins(
                                  fontSize: 14.sp,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                "Try adjusting your search or filters.",
                                style: GoogleFonts.poppins(
                                  fontSize: 12.sp,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                      return ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 12.sp),
                      itemCount: filteredClients.length,
                      itemBuilder: (context, index) {
                        final client = filteredClients[index];
                        final isCompleted = client.status == "Completed";

                        return Container(
                          margin: EdgeInsets.only(bottom: 12.sp),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withAlpha(25),
                                spreadRadius: 1,
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: IntrinsicHeight(
                              child: Row(
                                children: [
                                  Container(
                                    width: 6,
                                    color: isCompleted ? Colors.green : Colors.orange,
                                  ),
                                  Expanded(
                                    child: ListTile(
                                      contentPadding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 8.sp),
                                      title: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              client.name,
                                              style: GoogleFonts.poppins(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16.sp,
                                                height: 1.2,
                                              ),
                                            ),
                                          ),
                                          PopupMenuButton<String>(
                                            padding: EdgeInsets.zero,
                                            constraints: const BoxConstraints(),
                                            icon: const Icon(Icons.more_vert, color: Colors.grey),
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(10)),
                                            color: Colors.white,
                                            onSelected: (value) {
                                              if (value == 'view') {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => AddClientView(
                                                      client: client,
                                                      isViewOnly: true,
                                                    ),
                                                  ),
                                                );
                                              } else if (value == 'edit') {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => AddClientView(
                                                      client: client,
                                                      isViewOnly: false,
                                                    ),
                                                  ),
                                                );
                                              } else if (value == 'delete') {
                                                showDialog(
                                                  context: context,
                                                  builder: (context) => GlobalDialog(
                                                    title: "Delete Client",
                                                    content:
                                                        "Are you sure you want to delete this client? This action cannot be undone.",
                                                    leftButtonText: "Cancel",
                                                    rightButtonText: "Delete",
                                                    rightButtonColor: Colors.red,
                                                    onLeftButtonPressed: () =>
                                                        Navigator.pop(context),
                                                    onRightButtonPressed: () {
                                                      ref
                                                          .read(clientListProvider.notifier)
                                                          .deleteClient(client.id!);
                                                      Navigator.pop(context);
                                                    },
                                                  ),
                                                );
                                              }
                                            },
                                            itemBuilder: (context) => [
                                              PopupMenuItem(
                                                value: 'view',
                                                child: Row(
                                                  children: [
                                                    const Icon(Icons.visibility_outlined,
                                                        size: 20),
                                                    SizedBox(width: 8.sp),
                                                    const Text("View"),
                                                  ],
                                                ),
                                              ),
                                              PopupMenuItem(
                                                value: 'edit',
                                                child: Row(
                                                  children: [
                                                    const Icon(Icons.edit_outlined, size: 20),
                                                    SizedBox(width: 8.sp),
                                                    const Text("Edit"),
                                                  ],
                                                ),
                                              ),
                                              const PopupMenuDivider(),
                                              PopupMenuItem(
                                                value: 'delete',
                                                child: Row(
                                                  children: [
                                                    const Icon(Icons.delete_outline,
                                                        color: Colors.red, size: 20),
                                                    SizedBox(width: 8.sp),
                                                    const Text("Delete",
                                                        style:
                                                            TextStyle(color: Colors.red)),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      subtitle: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(height: 2.sp),
                                          Row(
                                            children: [
                                              Icon(Icons.phone_android,
                                                  size: 14.sp, color: Colors.grey),
                                              SizedBox(width: 4.sp),
                                              Text(client.phoneNumber,
                                                  style: GoogleFonts.poppins(
                                                      fontSize: 14.sp,
                                                      color: Colors.grey.shade700)),
                                            ],
                                          ),
                                          SizedBox(height: 4.sp),
                                          Row(
                                            children: [
                                              Icon(
                                                isCompleted
                                                    ? Icons.check_circle
                                                    : Icons.pending_actions,
                                                size: 14.sp,
                                                color: isCompleted
                                                    ? Colors.green
                                                    : Colors.orange,
                                              ),
                                              SizedBox(width: 4.sp),
                                              Text(client.status,
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 14.sp,
                                                    color: isCompleted
                                                        ? Colors.green
                                                        : Colors.orange.shade700,
                                                    fontWeight: FontWeight.w600,
                                                  )),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
            loading: () => const Center(
                child: CircularProgressIndicator(color: Colors.orange)),
            error: (err, stack) => Center(child: Text('Error: $err')),
          ),
                ),
                ]),
        ),
      ));
    });
  }
}
