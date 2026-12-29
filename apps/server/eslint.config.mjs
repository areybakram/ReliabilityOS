import eslint from '@eslint/js';
import tseslint from 'typescript-eslint';

const typedFiles = ['**/*.ts', '**/*.mts'];
const typedConfigs = tseslint.configs.recommendedTypeChecked.map((config) => ({
  ...config,
  files: typedFiles,
}));

export default tseslint.config(
  {
    ignores: ['dist/**', 'coverage/**', 'drizzle/**', 'node_modules/**'],
  },
  eslint.configs.recommended,
  ...typedConfigs,
  {
    files: typedFiles,
    languageOptions: {
      parserOptions: {
        projectService: true,
        tsconfigRootDir: import.meta.dirname,
      },
    },
    rules: {
      'no-console': 'error',
      eqeqeq: ['error', 'always'],
      '@typescript-eslint/no-extraneous-class': ['error', { allowWithDecorator: true }],
    },
  },
);
