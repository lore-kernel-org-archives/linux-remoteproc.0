Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798654285;
	b=YSWaXOCp06yCoLpXQFMXayIxQFcwxf97nZqTUz233JMc14eSiM6bps4iWmX97pcNBwO4
	 ibDDh5h6izzjR51YIa3hQfdlJrkQSgTOT6omumdyTu5myVGItwOjJ89eDd9IlgaCqFYQo
	 436/kR5zk43mxI0hPaZNPsEB74kCC3GLA+z2AMf3C3/ytcnZMveg1s7/L3oOoXv7IEpsT
	 cmn3zyx87/K0tNBOhYyYh6oO9VkGAyfRY5jVX7qETjCnLKUyDh6WcHAH4/RdlWYdSlsMA
	 vHLH4GLdfAnxRXMvGU2bcfmszSv7QXJthuGIrvixJ6pdKPvdKgCHVbuG5ObaJGZzw+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
	b=f0WycVg8xV0aztNtm9QZp6NG+q03DgPSELR70bwRmmPcdH0kvRcv1kKq4bx0yXWgjgnC
	 pMVFLihTnFnLRpJZODvJtVEk28kFyj8jAw8OJX8BJ0B4w+2TXUVDUYnlwbM8dbhjSSS8J
	 ZZENZ/f9MXumpv/TNCkLENZmb55OSU3eYtERNbpwKCKmi79NHYt0cKD/ro+r2EJ98wiPG
	 3FDnpm1Z2pXK8+0cIUVAh56NbnLkL+4/QiOQ0RnodJ8mWRqJMDlylOhblj2cMNs+LGXSC
	 ZUg3WiLWgHAXfYW0Wi7wAZS83RTz9g8sZJQ+CNoXjhf2RQMi8ceh0x6oiPQJ1qW/DSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZsq1AJF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9D6606A684
	for <linux-remoteproc@vger.kernel.org>; Wed, 30 Dec 2026 18:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B9D6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZsq1AJF
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-68254bbaa18so2402429d50.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 30 Dec 2026 10:11:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798654283; cv=none;
        d=google.com; s=arc-20260327;
        b=HNDYWLkkKpoJKCf3ULE83VsfVyqjPM8ypNimGacOH1yPCz9VSY8BkNyd6qYYM2F5Ii
         dHbDd2eiD1E4NtFmo7ZC7jcqvTazJy/ZTFSnA4wnDSglPGXcI27P9KN2qIic9tZT2bqZ
         GiQCmKCihUK6IShPCtTDsql9RiIzFOWqr5/jLDslFuaDkow2cH34X2FkMX91RjIY4GnF
         EYR933vEeFuBz95L5ajfBEnksJOtHR5ej8SMG7y04tR/+0JwTwmnwcKqomI8MseoL5qO
         aCWI5CwXhJ33N+uGC31pnJsPjqrbalf2QWs8VTzV38qpdHENiT3615swHTchOaDs25h5
         D4FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
        fh=KLQOm0nM3vw6XbN69hW1jA69rtdoCBvIRim0+w/y8b8=;
        b=j6oD9dPRa11Nj5tBk2e54sFc4kl7wrPYaZ90SmCZC0BuSKmaJaRUxYY1NIubOZHL0S
         P1ne8f0SYlAIYfq3oMHkQ3+cIvJUZ01l/g4gkd9kwpez7bC94fb497MTtqqv9MT0ci1W
         NN90YYMtF24PIh4YD77q2YqRJMPFs2KotFQvf8SeApNfJUDqpfL4uO2TMHEyxqCt/fTm
         Xcq60uOkCyjN/focHuLhwJKIzFAmvVB+TGpcJKfURamDQ1uu0goHXMrTig2U4ANk1su2
         2KnyVIpO3M8XXQ/vqghjQOnJQ5Ja8qTX24HuYY3/KlM2TLGdkG6JR6pyJum21b6j8GWS
         Bwqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798654283; x=1799259083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
        b=EZsq1AJFOpFwLdtOlpZFhWgy8oLMUd8E3/gqYrsUy2AsxcChiJtcfdNKv60DP6Shpx
         k5KmBZgZ8MSAqONA8S0vecxsXVTyIBea8mQpV88Q85cgDWZmdShA+xrzyoG+d2nm9LiJ
         DAkMmN2APbtoqLZKadSA+F30HPm9H+RUITu2sP2a49v4w02l9DPTOvmRSYNBos1ymj3J
         5RPDHOkyQbWqHBYuAJK0Z6sWC1ZYm6pgynbeM2m9RYohMRomZrSrJEm6Tg6kBQUqQFUr
         EXcJ5u083+3eDZsRfegjXUJHWMg+shMIpf0WOzvnCKaknVsEpmr1URJ1XqQiYt/lgStx
         Y+nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654283; x=1799259083;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
        b=G4nOZ50+jVKOB/xVDXPbmoO2VXFPPP0G19dWQFG21pR4TiW8HurQzfPfR0Gb1JwaGg
         xr5hexHSGMGoEbFktUqqwWSOAJO8wLJDQX0basHNBM5PyZytdhmczzb9T7c6+oe92zlO
         vzQLaVWU43vD66CzBni19lnOwqPNrdavGLaR2sH/nYqIO+PjUDdi/4IaD1NDNed4p1Qz
         pmhVMDAGFkqsUrNXPQP+z3gkajU3VCIr2CsQuqWBM/8N3aVdRYaMW0FVdZGu9g9QWQ7F
         wHjhuRyosfO8MXbEs0E8dfDRqjNVYA+9oNgkQSfKfEL8NLLArfTsMO4SVvaLLjZqveap
         uMkg==
X-Forwarded-Encrypted: i=1; AL+hErEeCpn0ZY5HyuyQ9QCD2X/IVxXSNt55Im4skzLbSd58RBq4oyNoVHD3ueg2dh5nkePzPIBp+/cmREYgPVPV512Z@vger.kernel.org
X-Gm-Message-State: AB4q+uE2i7XB0E1WhcndTRt+hEUgwk+h+RnSMJLelc/1vM5BpCqL3/Zv
	odU6FLB1G6jqz/OvPPlsnNPIpEcwT3kkRZ+CnjUZovLEgdL40TP0LX8jlVLE7WL2y5YRQKo/aH2
	mKD9WL3VBoqNif5/n2fBn2i7aZ2u4DSo=
X-Gm-Gg: AZFdTZcm2onVI4r4Wj/pgbHjLgTwI5b/Adan0xWP/QDfz2FWhOo5jcistCGvaELJ9iJ
	BR7Cd5BtLIajmGfrbOKaUxphFPFfdhVpBINYHpCRcq4DH0EpQHRDq7BOu7IbJDk6pHhn8eOFIYN
	fdUc6SMs24K8KQXXrOEFtor//ns2NhHUtvhVudhXCoF9letgoVwKXyGUqHzb6atJHdJCV+9wMXg
	Hrlc8XRqqEmuSrcwb7GJutjZd6rIV0T0s8N73SucKj9++R3/m1lwYloSx1DJ0ve9G/rCuq/WmJb
	KkstozwUj90uJtDr8JSFKWujYoI7hk7/isb3lpRlY7/L8Ss4UdBe7L/qkigZiD5D9t7InUYXxhF
	CYoyYoIa/V+qPRwar3qQsqrRhUYC6BASF4jP9HQsbXvz2LPHOTYhPPTGguINM27RFaZuvYd0QLX
	awH3K6D2WstpJTK5auEWE3jGHUutmPqO7MQn6cQYGO5DBDCbM=
X-Received: by 2002:a05:690e:1c07:b0:682:240a:7680 with SMTP id
 956f58d0204a3-682240a7c71mr6858871d50.35.1798654282991; Wed, 30 Dec 2026
 10:11:22 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com> <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
In-Reply-To: <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Wed, 30 Dec 2026 10:11:10 -0800
X-Gm-Features: Aa3M54q54u8IdquEAV_XJv_I3-ngCJaZZfxuDBiLXWD9B_Pndk1th1VdwfhGKAo
Message-ID: <CAPaKu7RYGtvyYGxg6kLhYvLS8THq7b44RqJNcKnS_wJpE_ZW7Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] iommu/arm-smmu-qcom: use identity mapping for X1E
 Q6V5 in EL2
To: Yijie Yang <yijie.yang@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
	Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-arm-msm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 7:27=E2=80=AFPM Yijie Yang <yijie.yang@oss.qualcomm=
.com> wrote:
>
>
>
> On 12/29/2026 9:31 AM, Chia-I Wu wrote:
> > When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no
>
> The code doesn't check EL2; the condition is "DSP has iommus and
> firmware lacks GET_RSCTABLE".
When in EL2, kernel manages iommu. But yeah, I will drop the EL2
reference and improve the commit message.

>
> > choice but to fall back to IOMMU_DOMAIN_IDENTITY.
> >
> > Assisted-by: LLM
> > Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
> > ---
> >   drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
> >   1 file changed, 13 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu=
/arm/arm-smmu/arm-smmu-qcom.c
> > index 583bd58fc7b5c..3a743ce3d89ce 100644
> > --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> > +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> > @@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_=
of_match[] __maybe_unused =3D {
> >       { }
> >   };
> >
> > +static const struct of_device_id qcom_smmu_pas_client_of_match[] __may=
be_unused =3D {
> > +     { .compatible =3D "qcom,x1e80100-adsp-pas" },
> > +     { .compatible =3D "qcom,x1e80100-cdsp-pas" },
> > +     { }
> > +};
> > +
> >   static const char * const qcom_smmu_500_tlbival_errata[] =3D {
> >       "qcom,eliza-smmu-500",
> >       "qcom,glymur-smmu-500",
> > @@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_=
device *smmu, int idx)
> >
> >   static int qcom_smmu_def_domain_type(struct device *dev)
> >   {
> > -     const struct of_device_id *match =3D
> > -             of_match_device(qcom_smmu_client_of_match, dev);
> > +     if (of_match_device(qcom_smmu_client_of_match, dev))
> > +             return IOMMU_DOMAIN_IDENTITY;
> > +
> > +     if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
> > +         !qcom_scm_is_pas_get_rsc_table_available())
>
> Why SCM directly rather than qcom_pas_is_get_rsc_table_available()
> from patch 1? If it's probe ordering, please add a comment.
Also that this driver checks qcom_scm_is_available instead of
qcom_pas_is_available. I will add a comment on both points.


>
> > +             return IOMMU_DOMAIN_IDENTITY;
> >
> > -     return match ? IOMMU_DOMAIN_IDENTITY : 0;
> > +     return 0;
> >   }
> >
> >   static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
> >
>
> --
> Best Regards,
> Yijie
>
