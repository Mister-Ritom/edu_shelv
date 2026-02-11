import 'package:edu_shelv/screens/auth/sign_up_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  static const String googleSvg = '''
<svg width="16" height="16" viewBox="0 0 16 16" fill="none" xmlns="http://www.w3.org/2000/svg">
<g clip-path="url(#clip0_4250_2923)">
<path d="M15.8442 8.18429C15.8442 7.64047 15.8001 7.09371 15.706 6.55872H8.16016V9.63937H12.4813C12.302 10.6329 11.7258 11.5119 10.8822 12.0704V14.0693H13.4602C14.9741 12.6759 15.8442 10.6182 15.8442 8.18429Z" fill="#3784FB"/>
<path d="M8.16023 16.0005C10.3179 16.0005 12.1375 15.2921 13.4632 14.0692L10.8852 12.0703C10.1679 12.5583 9.24199 12.8346 8.16317 12.8346C6.07609 12.8346 4.30647 11.4266 3.67153 9.53351H1.01123V11.5941C2.36931 14.2956 5.13543 16.0005 8.16023 16.0005Z" fill="#34A853"/>
<path d="M3.66852 9.53356C3.33341 8.53999 3.33341 7.46411 3.66852 6.47054V4.40991H1.01116C-0.123511 6.67043 -0.123511 9.33367 1.01116 11.5942L3.66852 9.53356Z" fill="#F5BE00"/>
<path d="M8.16023 3.16644C9.30078 3.1488 10.4031 3.57798 11.2291 4.36578L13.5132 2.08174C12.0669 0.72367 10.1474 -0.0229773 8.16023 0.000539111C5.13543 0.000539111 2.36931 1.70548 1.01123 4.40987L3.66859 6.4705C4.30059 4.57449 6.07315 3.16644 8.16023 3.16644Z" fill="#EF5A56"/>
</g>
<defs>
<clipPath id="clip0_4250_2923">
<rect width="16" height="16" fill="white"/>
</clipPath>
</defs>
</svg>
''';

  static const String appleSvg = ''' 
  <svg width="16" height="16" viewBox="0 0 16 16" fill="none" xmlns="http://www.w3.org/2000/svg">
<g clip-path="url(#clip0_4250_1728)">
<path d="M14.5281 12.469C14.2862 13.028 13.9998 13.5426 13.6679 14.0157C13.2156 14.6606 12.8452 15.107 12.5598 15.3549C12.1173 15.7618 11.6433 15.9702 11.1357 15.982C10.7712 15.982 10.3317 15.8783 9.82014 15.668C9.30687 15.4586 8.83518 15.3549 8.40389 15.3549C7.95156 15.3549 7.46644 15.4586 6.94754 15.668C6.42785 15.8783 6.0092 15.988 5.68911 15.9988C5.20231 16.0196 4.71709 15.8052 4.23276 15.3549C3.92364 15.0853 3.53698 14.6231 3.07379 13.9683C2.57681 13.269 2.16823 12.4582 1.84815 11.5338C1.50534 10.5353 1.3335 9.56839 1.3335 8.63232C1.3335 7.56006 1.56519 6.63525 2.02928 5.86026C2.39401 5.23776 2.87922 4.74671 3.48651 4.38623C4.0938 4.02574 4.74998 3.84205 5.45662 3.83029C5.84328 3.83029 6.35032 3.94989 6.98043 4.18495C7.60875 4.42079 8.0122 4.5404 8.18908 4.5404C8.32132 4.5404 8.76951 4.40055 9.52928 4.12174C10.2478 3.86318 10.8542 3.75612 11.351 3.79829C12.6971 3.90693 13.7084 4.43758 14.381 5.3936C13.1771 6.12306 12.5815 7.14476 12.5934 8.45544C12.6042 9.47635 12.9746 10.3259 13.7025 11.0004C14.0323 11.3135 14.4007 11.5555 14.8106 11.7273C14.7217 11.9851 14.6279 12.232 14.5281 12.469ZM11.4408 0.320274C11.4408 1.12046 11.1485 1.86759 10.5658 2.55912C9.86261 3.38122 9.01207 3.85627 8.08972 3.78131C8.07797 3.68531 8.07116 3.58428 8.07116 3.47811C8.07116 2.70993 8.40557 1.88783 8.99942 1.21565C9.29591 0.875319 9.67298 0.592335 10.1303 0.366593C10.5865 0.14422 11.0181 0.0212425 11.424 0.000183105C11.4359 0.107155 11.4408 0.214134 11.4408 0.320264V0.320274Z" fill="#121212"/>
</g>
<defs>
<clipPath id="clip0_4250_1728">
<rect width="16" height="16" fill="white"/>
</clipPath>
</defs>
</svg>

  ''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome back 👋",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              "Sign in to your account",
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 32),
            TextField(
              decoration: InputDecoration(
                labelText: "Email",
                hintText: "Your email address",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide.none,
                ),
                fillColor: Colors.grey.shade200,
                filled: true,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              obscureText: true,

              decoration: InputDecoration(
                labelText: "Password",
                hintText: "Your password(must be at least 8 characters)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide.none,
                ),
                fillColor: Colors.grey.shade200,
                filled: true,
              ),
            ),
            const SizedBox(height: 4),
            TextButton(onPressed: () {}, child: const Text("Forgot password?")),
            const SizedBox(height: 4),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text("Login"),
              ),
            ),
            const SizedBox(height: 4),
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignUpScreen(),
                    ),
                  );
                },
                child: RichText(
                  text: TextSpan(
                    text: "Don't have an account? ",
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                    children: [
                      TextSpan(
                        text: "Sign Up",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: Divider(color: Colors.grey, thickness: 1)),
                SizedBox(width: 8),
                Text(
                  "Or with",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                ),
                SizedBox(width: 8),
                Expanded(child: Divider(color: Colors.grey, thickness: 1)),
              ],
            ),
            SizedBox(height: 16),
            buildSocialButton(googleSvg, "Continue with Google", () {}),
            SizedBox(height: 12),
            buildSocialButton(appleSvg, "Continue with Apple", () {}),
          ],
        ),
      ),
    );
  }
}

Widget buildSocialButton(String svg, String label, VoidCallback onPressed) {
  return ElevatedButton.icon(
    onPressed: onPressed,
    icon: SvgPicture.string(svg, width: 16, height: 16),
    label: Text(label),
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      minimumSize: Size(double.infinity, 48),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: Colors.grey.shade300),
      ),
    ),
  );
}
