import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:testss/GlobalComponents/Global_Widgets/Date_field.dart';
import 'package:testss/GlobalComponents/Global_Widgets/Radio_Button.dart';
import 'package:testss/GlobalComponents/Global_Widgets/Textform_field.dart';
import 'package:testss/LocalStorage/client_model.dart';
import 'package:testss/LocalStorage/client_provider.dart';
import 'package:testss/LocalStorage/location_provider.dart';

import '../../../GlobalComponents/Global_Flag.dart';

class AddClientView extends ConsumerStatefulWidget {
  final Client? client;
  final bool isViewOnly;

  const AddClientView({
    super.key,
    this.client,
    this.isViewOnly = false,
  });

  @override
  ConsumerState createState() => _AddClientViewState();
}

class _AddClientViewState extends ConsumerState<AddClientView> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _clientNameController;
  late TextEditingController _phoneNumberController;
  late TextEditingController _visitDateController;
  late TextEditingController _currentLocationController;
  late TextEditingController _addressController;
  late String _selectedStatus;
  late TextEditingController _remarksController;

  @override
  void initState() {
    super.initState();
    _clientNameController =
        TextEditingController(text: widget.client?.name ?? "");
    _phoneNumberController =
        TextEditingController(text: widget.client?.phoneNumber ?? "");
    _visitDateController =
        TextEditingController(text: widget.client?.visitDate ?? "");
    _currentLocationController =
        TextEditingController(text: widget.client?.currentLocation ?? "");
    _addressController =
        TextEditingController(text: widget.client?.address ?? "");
    _selectedStatus =
        (widget.client?.status == "Completed" || widget.client?.status == "Pending")
            ? widget.client!.status
            : "Pending";
    _remarksController =
        TextEditingController(text: widget.client?.remarks ?? "");

    // Automatically fetch location ONLY for NEW clients
    if (widget.client == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(locationProvider.notifier).getCurrentLocation();
      });
    }
  }

  @override
  void dispose() {
    _clientNameController.dispose();
    _phoneNumberController.dispose();
    _visitDateController.dispose();
    _currentLocationController.dispose();
    _addressController.dispose();
    _remarksController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(locationProvider, (previous, next) {
      next.when(
        data: (position) {
          if (position != null) {
            _currentLocationController.text =
                "${position.latitude}, ${position.longitude}";
          }
        },
        error: (error, stackTrace) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Error fetching location: $error"),
              backgroundColor: Colors.red,
            ),
          );
        },
        loading: () {},
      );
    });

    return Sizer(builder: (context, orientation, deviceType) {
      return Scaffold(
          backgroundColor: Colors.white,
          //============================================
          appBar: AppBar(
            backgroundColor: Colors.orange,
            automaticallyImplyLeading: true,
            leading: IconButton(onPressed: () {
              Navigator.pop(context);
            }, icon: Icon(Icons.arrow_back_ios, color: Colors.white,)),
            title: Text(
              widget.isViewOnly
                  ? "View Client"
                  : (widget.client == null
                  ? GlobalFlag.add_client
                  : "Edit Client"),
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 18.sp,
              ),
            ),
            centerTitle: true,

          ),
          body: SafeArea(
            child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.all(16.0.sp),
                  child: Form(
                    key: _formKey,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GlobalTextFormField(
                            controller: _clientNameController,
                            labelText: GlobalFlag.client_name,
                            required: true,
                            prefixIcon: Icons.person_outline,
                            isReadOnly: widget.isViewOnly,
                          ),
                          SizedBox(height: 3.h,),

                          GlobalTextFormField(
                            controller: _phoneNumberController,
                            labelText: GlobalFlag.phone_number,
                            required: true,
                            maxLength: 10,
                            textInputType: TextInputType.phone,
                            prefixIcon: Icons.phone_outlined,
                            isReadOnly: widget.isViewOnly,
                          ),
                          SizedBox(height: 3.h,),

                          GlobalDateField(
                            controller: _visitDateController,
                            labelText: GlobalFlag.visit_date,
                            isReadOnly: widget.isViewOnly,
                            required: true,
                          ),
                          SizedBox(height: 3.h,),

                          GlobalTextFormField(
                            controller: _currentLocationController,
                            labelText: GlobalFlag.current_location,
                            prefixIcon: Icons.location_on_outlined,
                            isReadOnly: true,

                            suffixIcon: widget.isViewOnly
                                ? null
                                : ref.watch(locationProvider).maybeWhen(
                                      loading: () => const Padding(
                                        padding: EdgeInsets.all(12.0),
                                        child: SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Colors.orange),
                                        ),
                                      ),
                                      orElse: () => IconButton(
                                        icon: const Icon(Icons.my_location,
                                            color: Colors.orange),
                                        onPressed: () async {
                                          await ref
                                              .read(locationProvider.notifier)
                                              .getCurrentLocation();
                                          final locationState =
                                              ref.read(locationProvider);
                                          locationState.whenData((position) {
                                            if (position != null) {
                                              _currentLocationController.text =
                                                  "${position.latitude}, ${position.longitude}";
                                            }
                                          });
                                        },
                                      ),
                                    ),
                          ),
                          SizedBox(
                            height: 3.h,
                          ),

                          GlobalTextFormField(
                            controller: _addressController,
                            labelText: GlobalFlag.address,
                            prefixIcon: Icons.home_outlined,
                            maxLines: 2,
                            isReadOnly: widget.isViewOnly,
                          ),
                          SizedBox(height: 2.h,),

                          GlobalRadioButton(
                            labelText: GlobalFlag.status,
                            selectedValue: _selectedStatus,
                            options: const ["Pending", "Completed"],
                            isReadOnly: widget.isViewOnly,
                            onChanged: (value) {
                              setState(() {
                                _selectedStatus = value!;
                              });
                            },
                          ),
                          SizedBox(height: 5.h,),

                          GlobalTextFormField(
                            controller: _remarksController,
                            labelText: GlobalFlag.remarks,
                            maxLines: 2,
                            prefixIcon: Icons.comment_outlined,
                            isReadOnly: widget.isViewOnly,
                          ),
                          SizedBox(height: 5.h,),
                          if (!widget.isViewOnly)
                            SizedBox(
                              width: double.infinity,
                              height: 7.5.h,
                              child: ElevatedButton(
                                onPressed: () async {
                                  if (_formKey.currentState!.validate()) {
                                    final client = Client(
                                      id: widget.client?.id,
                                      name: _clientNameController.text,
                                      phoneNumber: _phoneNumberController.text,
                                      visitDate: _visitDateController.text,
                                      currentLocation: _currentLocationController
                                          .text,
                                      address: _addressController.text,
                                      status: _selectedStatus,
                                      remarks: _remarksController.text,
                                    );

                                    if (widget.client == null) {
                                      await ref
                                          .read(
                                          clientListProvider.notifier)
                                          .addClient(client);
                                    } else {
                                      await ref
                                          .read(
                                          clientListProvider.notifier)
                                          .updateClient(client);
                                    }

                                    if (context.mounted) {
                                      ScaffoldMessenger
                                          .of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(widget.client == null
                                              ? "Client Saved Successfully"
                                              : "Client Updated Successfully"),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                      Navigator.pop(context);
                                    }
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Text(
                                  widget.client == null
                                      ? GlobalFlag.save
                                      : "Update",
                                  style: GoogleFonts.poppins(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                        ],
                    ),
                    ),
                  ),
                )),

          );
    });
  }
}
