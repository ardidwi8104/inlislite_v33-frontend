import tseslint from '@typescript-eslint/eslint';
import pluginReact from 'eslint-plugin-react';
import pluginReactHook from 'eslint-plugin-react-hooks';

export default tseslint.defineConfig([
  {
    files: ['**/*.{ts,tsx,js,jsx}'],
    languageOptions: {
      ecmaVersion: 2022,
      sourceType: 'module',
    },
    plugins: {
      react: pluginReact,
      'react-hooks': pluginReactHook,
    },
    rules: {
      ...pluginReactHooks.recommended,
      ...pluginReact.recommended,
    },
  },
  {
    ignores: ['.next/', 'node_modules/'],
  },
]);