import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:biompus/models/note_model.dart';
import 'package:biompus/services/database_helper.dart';

class NoteView extends StatefulWidget {
  const NoteView({super.key, this.noteId});

  final int? noteId;

  @override
  State<NoteView> createState() => _NoteViewState();
}

class _NoteViewState extends State<NoteView> {
  final formKey = GlobalKey<FormState>();

  DatabaseHelper noteDatabase = DatabaseHelper.instance;

  final TextEditingController numberController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController majorController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  late NoteModel note;

  bool isLoading = false;
  bool isNewNote = false;

  @override
  void initState() {
    super.initState();
    refreshNotes();
  }

  @override
  void dispose() {
    numberController.dispose();
    nameController.dispose();
    majorController.dispose();
    descriptionController.dispose();
    addressController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  Future<void> refreshNotes() async {
    if (widget.noteId == null) {
      setState(() {
        isNewNote = true;
      });
      return;
    }

    final value = await noteDatabase.read(widget.noteId!);

    if (!mounted) return;

    setState(() {
      note = value;
      numberController.text = note.number ?? '';
      nameController.text = note.name ?? '';
      majorController.text = note.major ?? '';
      descriptionController.text = note.description ?? '';
      addressController.text = note.address ?? '';
      phoneController.text = note.phone ?? '';
    });
  }

  Future<void> createNote() async {
    setState(() {
      isLoading = true;
    });

    try {
      if (formKey.currentState != null &&
          formKey.currentState!.validate()) {
        formKey.currentState!.save();

        NoteModel model = NoteModel(
          numberController.text,
          nameController.text,
          majorController.text,
          descriptionController.text,
          addressController.text,
          phoneController.text,
        );

        if (isNewNote) {
          await noteDatabase.insert(model);
        } else {
          model.id = note.id;
          await noteDatabase.update(model);
        }

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isNewNote
                  ? "Note successfully added."
                  : "Note successfully updated.",
            ),
            backgroundColor:
                const Color.fromARGB(255, 4, 160, 74),
          ),
        );

        Navigator.pop(context, {
          'reload': true,
        });
      }
    } catch (error) {
      if (kDebugMode) {
        print(error);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isNewNote
                ? "Note failed to save."
                : "Note failed to update.",
          ),
          backgroundColor:
              const Color.fromARGB(255, 235, 108, 108),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> deleteNote() async {
    await noteDatabase.delete(note.id!);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Note successfully deleted."),
        backgroundColor:
            Color.fromARGB(255, 235, 108, 108),
      ),
    );

    Navigator.pop(context, {
      'reload': true,
    });
  }

  String? validateNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter a ID Number.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color.fromRGBO(247, 250, 252, 1.0),
      appBar: AppBar(
        backgroundColor:
          const Color.fromARGB(255, 203, 160, 106),
        elevation: 0.0,
        title: Text(
          isNewNote ? 'Tambah Data' : 'Ubah Data',
        ),
      ),

      body: SafeArea(
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: numberController,
                  decoration: const InputDecoration(
                    hintText: "Input Nomor Induk Mahasiswa",
                    labelText: 'NIM',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.0),
                      ),
                    ),
                  ),
                  keyboardType: TextInputType.number,
                  validator: validateNumber,
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    hintText: "Input Nama Lengkap",
                    labelText: 'Nama',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.0),
                      ),
                    ),
                  ),
                  keyboardType: TextInputType.name,
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: majorController,
                  decoration: const InputDecoration(
                    hintText: "Input Program Studi",
                    labelText: 'Prodi',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.0),
                      ),
                    ),
                  ),
                  keyboardType: TextInputType.multiline,
                  maxLines: 2,
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    hintText: "Input Keterangan",
                    labelText: 'Keterangan',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.0),
                      ),
                    ),
                  ),
                  keyboardType: TextInputType.multiline,
                  maxLines: 2,
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: addressController,
                  decoration: const InputDecoration(
                    hintText: "Input Alamat Lengkap",
                    labelText: 'Alamat',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.0),
                      ),
                    ),
                  ),
                  keyboardType: TextInputType.streetAddress,
                  maxLines: 2,
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: phoneController,
                  decoration: const InputDecoration(
                    hintText: "Input Nomor Telepon",
                    labelText: 'Telepon',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(10.0),
                      ),
                    ),
                  ),
                  keyboardType: TextInputType.phone,
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : createNote,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromRGBO(
                        94,
                        114,
                        228,
                        1.0,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.all(20),
                    ),
                    child: isLoading
                        ? const CircularProgressIndicator(
                            color: Colors.white,
                          )
                        : const Text(
                            "Save",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                  ),
                ),

                const SizedBox(height: 10),

                if (!isNewNote)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: deleteNote,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color.fromARGB(
                          255,
                          235,
                          108,
                          108,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(30),
                        ),
                        padding:
                            const EdgeInsets.all(20),
                      ),
                      child: const Text(
                        "Delete",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),

    );
  }
}