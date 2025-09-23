# Maven license plugin generic configuration samples
Injects a maven license plugin default configuration into your pluginManagement tag. Can be reused then multiple times
to check the licenses of dependencies.

## Motivation
You must have already come across the need on how to maintain and control the licenses and respective usage /
redistributability of the dependencies used within Java/Maven-based projects. For such a purpose the
[Apache Maven](https://maven.apache.org/) [Codehouse license plugin](https://www.mojohaus.org/license-maven-plugin/)
has been created.

The variety of parameter configuration of the plugin is vast. This tiny project aims at the need of having a stable
and reusable configuration that will:
- be valid through the entire project/portfolio of projects as the parent POM (via the pluginManagement tag)
- be strict on what licence schemes are allowed through your organization
- merge multiple various licence descriptions into one checked against the allow-list
- allow explicit exclusions on licenses allowed, i.e. the commit with such an exclusion is signed by a particular
developer (and reviewed during pull request processing)

## Genesis
The configuration gathered is based on license list supported by the
[Codehouse license plugin](https://www.mojohaus.org/license-maven-plugin/) and the dependency trees of respective
"child" project candidates.

### Codehouse license plugin support
The project is based on the plugin implementation stable at the time of its creation, i.e. version 2.5.0 (as of Nov 2025).
Feel free to update the plugin version and amend the lists accordingly. Any issues found within the config or process
contact the author, please.
The list is presented as it comes with the plugin run with `mvn license:license-list`:
```
[INFO] --- license:2.5.0:license-list (default-cli) @ maven-license-config-parent ---
[INFO] Adding a license repository jar:file:/Users/thrdy/.m2/repository/org/codehaus/mojo/license-maven-plugin/2.5.0/license-maven-plugin-2.5.0.jar!/META-INF/licenses
[INFO] Available licenses :
 * agpl_v3     : GNU Affero General Public License (AGPL) version 3.0
 * apache_v2   : Apache License version 2.0
 * bsd_2       : BSD 2-Clause License
 * bsd_3       : BSD 3-Clause License
 * cddl_v1     : COMMON DEVELOPMENT AND DISTRIBUTION LICENSE (CDDL) Version 1.0
 * epl_only_v1 : Eclipse Public License - v 1.0
 * epl_only_v2 : Eclipse Public License - v 2.0
 * epl_v1      : Eclipse Public + Distribution License - v 1.0
 * epl_v2      : Eclipse Public License - v 2.0 with Secondary License
 * eupl_v1_1   : European Union Public License v1.1
 * fdl_v1_3    : GNU Free Documentation License (FDL) version 1.3
 * gpl_v1      : GNU General Public License (GPL) version 1.0
 * gpl_v2      : GNU General Public License (GPL) version 2.0
 * gpl_v3      : GNU General Public License (GPL) version 3.0
 * lgpl_v2_1   : GNU General Lesser Public License (LGPL) version 2.1
 * lgpl_v3     : GNU General Lesser Public License (LGPL) version 3.0
 * mit         : MIT-License
```
plus a [Creative Commons CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) license with all consequences of its generosity
under the `cc0_v1_0` tag. 

All the licenses available in the next-bulleted paragraph projects' dependencies are merged into the list items as presented
after the '*' character. E.g. any for of the Apache License v2.0 is presented as 'apache_v2' for conformity.

The projects used for the purpose:
- The [Spring-boot petclinic](https://github.com/spring-projects/spring-petclinic) project (having spring-boot-starter-parent:3.5.0 as its parent)
- The [Helidon MP](https://helidon.io/docs/v4/mp/introduction) project (having helidon-mp:4.2.7 as its parent)

## Usage
To force the usage of dependencies you only admit you need to make the following steps in your maven-based project:

### Parent preparation
1. Clone this repository and cd to its working directory
1. Run `mvn initialize` to inject all the rules into the modules' pom.xml files
1. cd to the project's module which you want to use as your project's parent to imply maven license plugin usage of
1. Run `mvn install` to install the respective pom.xml into your local repository or `mvn deploy` to push to your organization's one

### Use in your project
In your project's root pom.xml make the following changes:

#### Build plugin invocation
Find the
```
<build>
    <plugins>
```
part and add the following plugin definition there:
```
        <plugin>
            <groupId>org.codehaus.mojo</groupId>
            <artifactId>license-maven-plugin</artifactId>
            <version>2.5.0</version>
        </plugin>
```
This will ensure usage of the licenses whitelist and license merged names from the parent pom.xml (see next section)

#### Parent definition
In the root \<project\> tag, you have to specify a parent section defining the \<pluginManagement\> for the license
plugin with all of its example configuration. I.e. both the whitelisted license tags and the merge rules.

##### Plain parent
When your original project does not have any parent at all, you shall use only the "plain" one with the following
simple specification:
```
<parent>
    <groupId>eu.data4ce.maven.license</groupId>
    <artifactId>maven-license-config-plain</artifactId>
    <version>0.99.0</version>
</parent>
```

##### "Parented" projects
There are cases when your project needs a parent already defined. Since the Maven's concept does not allow inheritance
from more than one parent we need to inject the pluginManagement and its configuration in a façade-like manner. I.e.
the parent you will be specifying is a proxy to real parent. E.g. to the Spring-boot or Helidon-MP ones. Similar to
the plain case in previous paragraph, the parent is defined as follows:

1. Spring-boot, version 3.5.0:
```
<parent>
    <groupId>eu.data4ce.maven.license</groupId>
    <artifactId>maven-license-config-spring-boot</artifactId>
    <version>3.5.0</version>
</parent>
```
2. HelidonMP, version 4.2.7:
```
<parent>
    <groupId>eu.data4ce.maven.license</groupId>
    <artifactId>maven-license-config-helidon-mp</artifactId>
    <version>4.2.7</version>
</parent>
```

Of course, you will probably need to update the spring-boot/helidonMP or other framework used
version. In such case you only need to change the version in the respective modules of this project
and re-run the installation/deployment of the updated pom.xml files.

#### Allowed licenses overriding
By default, all the licenses mentioned in section [Codehouse license plugin support](#codehouse-license-plugin-support)
are allowed by the default example provided in this project. As the license keys are provided as whitelist, you can
either add items to the blacklist or completely override the whitelist.
Both from conceptual and readability perspective the first option is preferred.

##### License exclusion
Providing an extra configuration with excluded licenses, you can remove the unwanted ones from the whitelist. This is
the way how to remove "apache_v2" and "bsd_3" from the supported licenses:
```
    <!-- Original specification -->
    <build>
        <plugins>
            :
            :
            <plugin>
                <groupId>org.codehaus.mojo</groupId>
                <artifactId>license-maven-plugin</artifactId>
                <version>2.5.0</version>
                
    <!-- Excluded license tags -->
                <configuration>
                    <excludedLicenses>
                        <excludedLicense>apache_v2</excludedLicense>
                        <excludedLicense>bsd_3</excludedLicense>
                    </excludedLicenses>
                </configuration>
            </plugin>
            :
            :
        </plugins>
    </build>
```

##### License inclusion
This case is the more complicated one. If you want to include some more licenses than provided in the whitelist, you'd
better use this project as an example only and define your own list in separate version of the pom. Nevertheless, you
can still override the whitelist but need to dig deeper into the pom.xml xPath for the purpose. Having the following
snippet configured in your pom.xml provides an alternative whitelist of licenses for "apache_v2" and "bsd_3" allowed:
```
    <!-- Original specification -->
    <build>
        <plugins>
            :
            :
            <plugin>
                <groupId>org.codehaus.mojo</groupId>
                <artifactId>license-maven-plugin</artifactId>
                <version>2.5.0</version>
                
    <!-- Overridden included license tags -->
                <executions>
                    <execution>
                        <id>generate-and-check-licences</id>
                        <phase>generate-resources</phase>
                        <goals>
                            <goal>add-third-party</goal>
                            <goal>aggregate-add-third-party</goal>
                        </goals>
                        <configuration>
                            <includedLicenses>
                                <includedLicense>apache_v2</includedLicense>
                                <includedLicense>bsd_3</includedLicense>
                            </includedLicenses>
                        </configuration>
                    </execution>
                </executions>
            </plugin>
            :
            :
        </plugins>
    </build>
```
*Note: The \<configuration\> tag is now provided to particular execution and phase only.*