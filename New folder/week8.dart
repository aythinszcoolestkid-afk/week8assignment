final _formKey = GlobalKey<FormState>();
final _nameCtrl = TextEditingController();
final _amountCtrl = TextEditingController();
String? _recipientType;
bool _notifyRecipient = true;

Form(
  key: _formKey,
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AppTextField(
        label: 'Recipient name',
        controller: _nameCtrl,
        validator: (v) => (v == null || v.trim().isEmpty) ? 'Name is required' : null,
      ),
      const SizedBox(height: 12),
      DropdownButtonFormField<String>(
        value: _recipientType,
        decoration: const InputDecoration(labelText: 'Recipient type'),
        items: const [
          DropdownMenuItem(value: 'personal', child: Text('Personal')),
          DropdownMenuItem(value: 'business', child: Text('Business')),
        ],
        onChanged: (v) => _recipientType = v,
        validator: (v) => v == null ? 'Please select a type' : null,
      ),
      const SizedBox(height: 12),
      AppTextField(
        label: 'Amount',
        controller: _amountCtrl,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d+(\.\d{0,2})?$')),
        ],
        validator: (v) {
          if (v == null || v.isEmpty) return 'Amount is required';
          final value = double.tryParse(v);
          if (value == null || value <= 0) return 'Enter a valid amount';
          return null;
        },
      ),
      const SizedBox(height: 12),
      SwitchListTile(
        title: const Text('Notify recipient'),
        value: _notifyRecipient,
        onChanged: (v) => _notifyRecipient = v,
      ),
      const SizedBox(height: 16),
      PrimaryButton(
        label: 'Send',
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            // proceed
          }
        },
      ),
    ],
  ),
)