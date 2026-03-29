import AnimatedText from "@/components/AnimatedText.js";
import { GithubIcon } from "@/components/Icons.js";
import Layout from "@/components/Layout.js";
import Head from "next/head.js";
import Image from "next/image.js";
import Link from "next/link.js";
import React, { useContext } from "react";
import { motion } from "motion/react";
import TransitionEffect from "@/components/TransitionEffect.js";
import { languageContext } from "@/contexts/useLanguageContext.js";
import translation from "@/translation.js";

// Import project images
import project1 from "../../public/images/projects/crypto-screener-cover-image.jpg";
import project2 from "../../public/images/projects/agency-website-cover-image.jpg";
import project3 from "../../public/images/projects/portfolio-cover-image.jpg";
import project4 from "../../public/images/projects/fashion-studio-website.jpg";
import project5 from "../../public/images/projects/nft-collection-website-cover-image.jpg";
import project6 from "../../public/images/projects/devdreaming.jpg";

const FramerImage = motion(Image);

const FeaturedProject = ({ type, title, summary, img, link, github, visitText }) => {
  return (
    <article
      className="w-full flex items-center justify-between rounded-br-2xl
    rounded-3xl border border-solid border-dark bg-light shadow-2xl p-12 relative dark:bg-dark dark:border-light
    lg:flex-col lg:p-8 xs:rounded-2xl xs:rounded-br-3xl xs:p-4
    "
    >
      <div
        className="absolute top-0 -right-3 -z-10 w-[101%] h-[103%]
      rounded-[2.5rem] bg-dark rounded-br-3xl dark:bg-light xs:-right-3 sm:h-[102%] xs:w-full xs:rounded-[1.5rem]"
      />
      <Link
        href={link}
        target="_blank"
        className="w-1/2 cursor-pointer overflow-hidden rounded-lg lg:w-full"
      >
        <FramerImage
          src={img}
          alt={title}
          className="w-full h-auto"
          whileHover={{ scale: 1.05 }}
          transition={{ duration: 0.2 }}
          priority
          sizes="(max-width: 768px) 100vw,
                (max-width: 1200px) 50vw,
                50vw"
        />
      </Link>
      <div className="w-1/2 flex flex-col items-start justify-between pl-6 lg:w-full lg:pl-0 lg:pt-6">
        <span className="text-primary font-medium text-xl dark:text-primaryDark xs:text-base">
          {type}
        </span>
        <Link
          href={link}
          target="_blank"
          className="hover:underline underline-offset-2"
        >
          <h2 className="my-2 w-full text-left text-4xl font-bold dark:text-light lg:text-3xl sm:text-2xl">
            {title}
          </h2>
        </Link>
        <p className="my-2 font-medium text-dark dark:text-light sm:text-sm">
          {summary}
        </p>
        <div className="mt-2 flex items-center">
          <Link href={github} target="_blank" className="w-10">
            <GithubIcon />
          </Link>
          <Link
            href={link}
            target="_blank"
            className="ml-4 rounded-lg bg-dark text-light p-2 px-6 text-lg font-semibold
            dark:bg-light dark:text-dark sm:px-4 sm:text-base
            "
          >
            {visitText}
          </Link>
        </div>
      </div>
    </article>
  );
};

const Project = ({ title, type, img, link, github, visitText }) => {
  return (
    <article
      className="w-full flex flex-col items-center justify-center
     rounded-2xl border border-solid border-dark bg-light p-6 relative dark:bg-dark
     dark:border-light xs:p-4
     "
    >
      <div
        className="absolute top-0 -right-3 -z-10 w-[101%] h-[103%]
       rounded-[2rem] bg-dark rounded-br-3xl dark:bg-light md:-right-2 md:w-[101%] xs:h-[102%] xs:rounded-[1.5rem]"
      />
      <Link
        href={link}
        target="_blank"
        className="w-full cursor-pointer overflow-hidden rounded-lg"
      >
        <FramerImage
          src={img}
          alt={title}
          className="w-full h-auto"
          whileHover={{ scale: 1.05 }}
          transition={{ duration: 0.2 }}
          priority
          sizes="(max-width: 768px) 100vw,
                (max-width: 1200px) 50vw,
                50vw"
        />
      </Link>
      <div className="w-full flex flex-col items-start justify-between mt-4">
        <span className="text-primary dark:text-primaryDark font-medium text-xl lg:text-lg md:text-base">
          {type}
        </span>
        <Link
          href={link}
          target="_blank"
          className="hover:underline underline-offset-2"
        >
          <h2 className="my-2 w-full text-left text-3xl font-bold lg:text-2xl">{title}</h2>
        </Link>
        <div className="w-full mt-2 flex items-center justify-between">
          <Link
            href={link}
            target="_blank"
            className="text-lg font-semibold underline md:text-base"
          >
            {visitText}
          </Link>
          <Link href={github} target="_blank" className="w-8 md:w-6">
            <GithubIcon />
          </Link>
        </div>
      </div>
    </article>
  );
};

const Projects = () => {
  const { language } = useContext(languageContext);
  const t = translation[language];

  return (
    <>
      <Head>
        <title>Elsha Series | Projects</title>
        <meta name="description" content="Discover my portfolio of web and mobile development projects" />
      </Head>
      <TransitionEffect />
      <main className="w-full mb-16 flex flex-col items-center justify-center dark:text-light">
        <Layout className="pt-16">
          <AnimatedText
            text={t.projects_header}
            className="mb-16 lg:!text-7xl sm:!text-6xl xs:!text-4xl"
          />

          <div className="grid grid-cols-12 gap-24 gap-y-32 xl:gap-x-16 lg:gap-x-8 md:gap-y-24 sm:gap-x-0">
            {/* Featured Project 1 */}
            <div className="col-span-12">
              <FeaturedProject
                title="E-Commerce Platform"
                summary="A full-stack e-commerce platform built with Next.js, Node.js, and MongoDB.
                Features include user authentication, product catalog, shopping cart, payment integration with Stripe,
                and an admin dashboard for inventory management."
                link="https://github.com/hydilois"
                type={t.featured_project}
                img={project1}
                github="https://github.com/hydilois"
                visitText={t.visit_project}
              />
            </div>

            {/* Project 2 & 3 */}
            <div className="col-span-6 sm:col-span-12">
              <Project
                title="Agency Portfolio Website"
                link="https://github.com/hydilois"
                type={t.web_app}
                img={project2}
                github="https://github.com/hydilois"
                visitText={t.visit}
              />
            </div>
            <div className="col-span-6 sm:col-span-12">
              <Project
                title="Developer Portfolio"
                link="https://github.com/hydilois"
                type={t.web_app}
                img={project3}
                github="https://github.com/hydilois"
                visitText={t.visit}
              />
            </div>

            {/* Featured Project 2 */}
            <div className="col-span-12">
              <FeaturedProject
                title="Mobile Banking App"
                summary="A React Native mobile application for banking services.
                Includes features like account management, fund transfers, bill payments,
                transaction history, and biometric authentication for enhanced security."
                link="https://github.com/hydilois"
                type={t.mobile_app}
                img={project4}
                github="https://github.com/hydilois"
                visitText={t.visit_project}
              />
            </div>

            {/* Project 4 & 5 */}
            <div className="col-span-6 sm:col-span-12">
              <Project
                title="NFT Marketplace"
                link="https://github.com/hydilois"
                type={t.web_app}
                img={project5}
                github="https://github.com/hydilois"
                visitText={t.visit}
              />
            </div>
            <div className="col-span-6 sm:col-span-12">
              <Project
                title="REST API Service"
                link="https://github.com/hydilois"
                type={t.api_project}
                img={project6}
                github="https://github.com/hydilois"
                visitText={t.visit}
              />
            </div>

            {/* Featured Project 3 */}
            <div className="col-span-12">
              <FeaturedProject
                title="Task Management System"
                summary="A comprehensive project management tool built with React and Firebase.
                Features include real-time collaboration, task assignments, progress tracking,
                file sharing, and integrated chat functionality for team communication."
                link="https://github.com/hydilois"
                type={t.featured_project}
                img={project3}
                github="https://github.com/hydilois"
                visitText={t.visit_project}
              />
            </div>
          </div>
        </Layout>
      </main>
    </>
  );
};

export default Projects;
