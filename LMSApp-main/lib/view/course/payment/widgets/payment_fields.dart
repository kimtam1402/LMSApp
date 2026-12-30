
import 'package:flutter/material.dart';

class PaymentFields extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController cardNumberController;
  final TextEditingController expiryController;
  final TextEditingController cvvController;
  final TextEditingController nameController;
  final TextStyle errorStyle;

  const PaymentFields({
    super.key,
    required this.formKey,
    required this.cardNumberController,
    required this.expiryController,
    required this.cvvController,
    required this.nameController,
    required this.errorStyle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Payment Method',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          _buildCardNumberField(),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _buildExpiryField(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildCvvField(),
              ),
            ],
          ),

          const SizedBox(height: 12),

          _buildNameField(),
        ],
      ),
    );
  }

  Widget _buildCardNumberField() {
    return TextFormField(
      controller: cardNumberController,
      keyboardType: TextInputType.number,
      maxLength: 16,
      decoration: _buildInputDecoration(
        label: 'Card Number',
        hint: '1234 5678 9012 3456',
        icon: Icons.credit_card,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter card number';
        }

        if (value.length != 16) {
          return 'Invalid card number';
        }

        return null;
      },
    );
  }

  Widget _buildExpiryField() {
    return TextFormField(
      controller: expiryController,
      keyboardType: TextInputType.datetime,
      maxLength: 5,
      decoration: _buildInputDecoration(
        label: 'Expiry Date',
        hint: 'MM/YY',
        icon: Icons.calendar_today,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Enter expiry date';
        }

        if (!RegExp(r'^\d{2}/\d{2}$').hasMatch(value)) {
          return 'Invalid date';
        }

        return null;
      },
    );
  }

  Widget _buildCvvField() {
    return TextFormField(
      controller: cvvController,
      keyboardType: TextInputType.number,
      obscureText: true,
      maxLength: 4,
      decoration: _buildInputDecoration(
        label: 'CVV',
        hint: '123',
        icon: Icons.security,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Enter CVV';
        }

        if (value.length < 3 || value.length > 4) {
          return 'Invalid CVV';
        }

        return null;
      },
    );
  }

  Widget _buildNameField() {
    return TextFormField(
      controller: nameController,
      textCapitalization: TextCapitalization.words,
      decoration: _buildInputDecoration(
        label: 'Cardholder Name',
        hint: 'Enter cardholder name',
        icon: Icons.person,
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter cardholder name';
        }

        return null;
      },
    );
  }

  InputDecoration _buildInputDecoration({
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon),
      counterText: '',
      filled: true,
      fillColor: Colors.grey.shade100,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Colors.grey.shade200,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Colors.black,
          width: 1.5,
        ),
      ),
      errorStyle: errorStyle,
    );
  }
}
