<?php
/**
 * @file plugins/themes/probsciProV2/ProbSciProV2ThemePlugin.inc.php
 *
 * OJS 3.3 / 3.4 compatible ThemePlugin implementing the Pro v2 light-theme
 * design with Three.js particle animations, issue deck, and full journal UI.
 */

import('lib.pkp.classes.plugins.ThemePlugin');

class ProbSciProV2ThemePlugin extends ThemePlugin {
	/**
	 * Initialize the theme's styles, scripts, and options.
	 */
	public function init() {
		// Theme options (configurable in OJS Website -> Appearance -> Theme)
		$this->addOption('journalEIssn', 'FieldText', [
			'label' => __('plugins.themes.probsciProV2.option.eIssn.label'),
			'description' => __('plugins.themes.probsciProV2.option.eIssn.description'),
			'default' => '3049-1584',
		]);

		$this->addOption('submitEmail', 'FieldText', [
			'label' => __('plugins.themes.probsciProV2.option.submitEmail.label'),
			'description' => __('plugins.themes.probsciProV2.option.submitEmail.description'),
			'default' => 'editor.probsci@gmail.com',
		]);

		$this->addOption('enableParticles', 'FieldCheckbox', [
			'label' => __('plugins.themes.probsciProV2.option.enableParticles.label'),
			'default' => true,
		]);

		// Load Pro v2 design stylesheet (includes embedded Schibsted Grotesk & Newsreader fonts)
		$this->addStyle('probsci-prov2', 'styles/probsci-prov2.css');
		$this->addStyle('probsci-ojs-overrides', 'styles/ojs-overrides.css');

		// Load UI interactions and Three.js particle animation
		$this->addScript('probsci-ui', 'js/probsci-ui.js', ['contexts' => ['frontend']]);
		if ($this->getOption('enableParticles')) {
			$this->addScript('probsci-particles', 'js/probsci-particles.js', ['contexts' => ['frontend']]);
		}

		// Register navigation menu areas
		$this->addMenuArea(['primary', 'user']);

		// Hook template rendering to pass theme variables (cover URL, issue list, journal particulars)
		HookRegistry::register('TemplateManager::display', [$this, 'addThemeTemplateData']);
	}

	/**
	 * Inject shared Pro v2 data into Smarty templates.
	 */
	public function addThemeTemplateData($hookName, $args) {
		$templateMgr = $args[0];
		$request = Application::get()->getRequest();
		$context = $request->getContext();

		$themePath = $request->getBaseUrl() . '/' . $this->getPluginPath();
		$templateMgr->assign([
			'probsciThemePath' => $themePath,
			'probsciCoverUrl' => $themePath . '/assets/cover-v3i2.webp',
			'probsciEIssn' => $this->getOption('journalEIssn') ?: '3049-1584',
			'probsciSubmitEmail' => $this->getOption('submitEmail') ?: 'editor.probsci@gmail.com',
			'probsciParticlesEnabled' => (bool) $this->getOption('enableParticles'),
		]);

		// Provide published issues for the 3D archive deck on the homepage
		if ($context) {
			$issueDao = DAORegistry::getDAO('IssueDAO');
			$issuesIterator = $issueDao->getPublishedIssues($context->getId());
			$allIssues = $issuesIterator ? $issuesIterator->toArray() : [];
			$templateMgr->assign('probsciAllIssues', $allIssues);
		}

		return false;
	}

	/**
	 * @copydoc Plugin::getDisplayName()
	 */
	public function getDisplayName() {
		return __('plugins.themes.probsciProV2.name');
	}

	/**
	 * @copydoc Plugin::getDescription()
	 */
	public function getDescription() {
		return __('plugins.themes.probsciProV2.description');
	}
}
