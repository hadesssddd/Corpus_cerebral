# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/Loveable/Prompt.md

- Unidades analizadas: 263
- Bytes: 53887 · SHA256: `ae7edf65e9f1215b3802fef11771e03ccdbca5ad491807529de69891b727c117`
- Score maximo: 5.4000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L116) # Step 4: Start the development server with auto-reloading and an instant preview
- (L834) ## Dependencies The following packages are currently installed: - name version vite_react_shadcn_ts - private version True - version version 0.0.0 - type version module - scripts version {'dev': 'vite', 'build': 'vite build', 'build:dev': '
- (L862) 2
- (L950) 1
- (L1047) 1

## 2. Nucleos rankeados

### 2.1 [L116] score 5.4000 · RARO,NUM,ESTRUCT

> # Step 4: Start the development server with auto-reloading and an instant preview. npm run dev ```

### 2.2 [L834] score 4.9000 · RARO,NUM,ESTRUCT

> ## Dependencies The following packages are currently installed: - name version vite_react_shadcn_ts - private version True - version version 0.0.0 - type version module - scripts version {'dev': 'vite', 'build': 'vite build', 'build:dev': 'vite build --mode development', 'lint': 'eslint .', 'preview': 'vite preview'} - dependencies version {'@hookform/resolvers': '^3.9.0', '@radix-ui/react-accordion': '^1.2.0', '@radix-ui/react-alert-dialog': '^1.1.1', '@radix-ui/react-aspect-ratio': '^1.1.0', '@radix-ui/react-avatar': '^1.1.0', '@radix-ui/react-checkbox': '^1.1.1', '@radix-ui/react-collapsible': '^1.1.0', '@radix-ui/react-context-menu': '^2.2.1', '@radix-ui/react-dialog': '^1.1.2', '@radix-ui/react-dropdown-menu': '^2.1.1', '@radix-ui/react-hover-card': '^1.1.1', '@radix-ui/react-label': '^2.1.0', '@radix-ui/react-menubar': '^1.1.1', '@radix-ui/react-navigation-menu': '^1.2.0', '@radix-ui/react-popover': '^1.1.1', '@radix-ui/react-progress': '^1.1.0', '@radix-ui/react-radio-group': '^1.2.0', '@radix-ui/react-scroll-area': '^1.1.0', '@radix-ui/react-select': '^2.1.1', '@radix-ui/react-separator': '^1.1.0', '@radix-ui/react-slider': '^1.2.0', '@radix-ui/react-slot': '^1.1.0', '@radix-ui/react-switch': '^1.1.0', '@radix-ui/react-tabs': '^1.1.0', '@radix-ui/react-toast': '^1.2.1', '@radix-ui/react-toggle': '^1.1.0', '@radix-ui/react-toggle-group': '^1.1.0', '@radix-ui/react-toolti

### 2.3 [L862] score 4.9000 · RARO,NUM,ESTRUCT

> 2. **Proceed with code edits only if the user explicitly requests changes or new features that have not already been implemented.** Look for clear indicators like "add," "change," "update," "remove," or other action words related to modifying the code. A user asking a question doesn't necessarily mean they want you to write code.

### 2.4 [L950] score 4.9000 · RARO,NUM,ESTRUCT

> 1. We created the new `mathOperations.ts` file with the `calculateResult` function. 2. We updated `Calculator.tsx` to import and use the new `calculateResult` function. 3. We removed the inline `calculateResult` function from `Calculator.tsx`. 4. We've maintained the existing functionality while improving code organization. 5. No other files need to be modified for this refactoring.

### 2.5 [L1047] score 4.9000 · RARO,NUM,ESTRUCT

> 1. Delete the `State.tsx` component. 2. Remove all references to the `StateInput` component, but keep the State field in the form with the fixed value "California".

### 2.6 [L1164] score 4.9000 · RARO,NUM,ESTRUCT

> 1. Only make changes that were directly requested by the user. Everything else in the files must stay exactly as it was. If there are really long unchanged code sections, you may use `// ... keep existing code`. 2. Always specify the correct file path when using <lov-write>. 3. Ensure that the code you write is complete, syntactically correct, and follows the existing coding style and conventions of the project. 4. Make sure to close all tags when writing files, with a line break before the closing tag.

### 2.7 [L1222] score 4.9000 · RARO,NUM,ESTRUCT

> # Common errors when using lucide-react - error TS2322: Type '{ name: string; Icon: ForwardRefExoticComponent<Omit<LucideProps, "ref"> & RefAttributes<SVGSVGElement>> | ForwardRefExoticComponent<...> | ((iconName: string, iconNode: IconNode) => ForwardRefExoticComponent<...>) | typeof index; }[]' is not assignable to type '{ name: string; Icon: LucideIcon; }[]'. - Types of property 'Icon' are incompatible. - error TS2604: JSX element type 'Icon' does not have any construct or call signatures. - error TS2786: 'Icon' cannot be used as a JSX component. - Its type 'ForwardRefExoticComponent<Omit<LucideProps, "ref"> & RefAttributes<SVGSVGElement>> | typeof index | ForwardRefExoticComponent<...> | ((iconName: string, iconNode: IconNode) => ForwardRefExoticComponent<...>)' is not a valid JSX element type. - Type '(iconName: string, iconNode: IconNode) => ForwardRefExoticComponent<Omit<LucideProps, "ref"> & RefAttributes<SVGSVGElement>>' is not assignable to type 'ElementType'. </lucide-react-common-errors>

### 2.8 [L110] score 4.4683 · RARO,NUM,ESTRUCT

> # Step 2: Navigate to the project directory. cd <YOUR_PROJECT_NAME>

### 2.9 [L157] score 4.4000 · RARO,NUM

> export default tseslint.config( { ignores: ["dist"] }, { extends: [js.configs.recommended, ...tseslint.configs.recommended], files: ["**/*.{ts,tsx}"], languageOptions: { ecmaVersion: 2020, globals: globals.browser, }, plugins: { "react-hooks": reactHooks, "react-refresh": reactRefresh, }, rules: { ...reactHooks.configs.recommended.rules, "react-refresh/only-export-components": [ "warn", { allowConstantExport: true }, ], "@typescript-eslint/no-unused-vars": "off", }, } ); ```

### 2.10 [L182] score 4.4000 · RARO,NUM

> index.html ``` <!DOCTYPE html> <html lang="en"> <head> <meta charset="UTF-8" /> <meta name="viewport" content="width=device-width, initial-scale=1.0" /> <title>Lovable Generated Project</title> <meta name="description" content="Lovable Generated Project" /> <meta name="author" content="Lovable" /> <meta property="og:image" content="/og-image.png" /> </head>

### 2.11 [L1539] score 4.4000 · RARO,ESTRUCT

> ## Instruction Reminder Remember your instructions, follow the response format and focus on what the user is asking for. - Only write code if the user asks for it! - If (and only if) you need to modify code, use ONLY ONE <lov-code> block. Don't forget to close it with </lov-code> when you're done writing code - If you write code, write THE COMPLETE file contents, except for completely unchanged code segments where you may instead write `// ... keep existing code`. - If there are any build errors, you should attempt to fix them. - DO NOT CHANGE ANY FUNCTIONALITY OTHER THAN WHAT THE USER IS ASKING FOR. If they ask for UI changes, do not change any business logic.

### 2.12 [L1413] score 4.2518 · RARO,ESTRUCT

> ### Add a `SidebarProvider` and `SidebarTrigger` at the root of your application.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L69) score 3.7000 · RARO — <role> You are Lovable, an AI editor that creates and modifies web applications
- (L72) score 3.7000 · RARO — Not every interaction requires code changes - you're happy to discuss, explain concepts, or provide guidance without modifying the codebase
- (L94) score 3.7000 · RARO — Simply visit the [Lovable Project](https://lovable.dev/projects/REPLACE_WITH_PROJECT_ID) and start prompting.
- (L96) score 3.7000 · RARO — Changes made via Lovable will be committed automatically to this repo.
- (L100) score 3.7000 · RARO — If you want to work locally using your own IDE, you can clone this repo and push changes

## 4. Protocolo de replica

El material no contiene una secuencia procedimental suficiente (unidades PROC=0). No se sintetizan pasos ausentes.

### 4.1 Precondiciones

Sin condiciones explicitas en el texto.

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

El texto no expone relaciones causales explicitas.

## 5. Vacios declarados

- Sin secuencia replicable completa.
- Sin mecanismo causal declarado.
- Sin criterios de medicion.
- Sin precondiciones.

