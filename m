Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303045;
	b=IimtDETC0D87g9UhcoTuE+JOOaCxOlAWfWdK5M2XjMph09RvdA4C0tNNcWucW2QX2Cfs
	 DA7xU7nthFHPlx8S9j86zO0gzp0kLeFpDQTy8Vk1p6eaIc0HhILkYAmPVEraf4/NWGIQ5
	 gRHBgZ/vU5tssT0W//EDc85iV+kyIlzqQWn5aa2WF5kCSrB72a4aD42pPBtBvfl+yhLtW
	 HJGkEw8fjrf0PlfIGPgjhiVRY+ZZB0oONLyz+Spt5cRMofQt+jTGp4r5N8RUogLmCtEzX
	 5hJHnoCwfWYM65f9Iu8QUkmEcIVh3GIJ6QH08TQQYBA+52EaQaVtwKFiq6uIY/Mw95w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303045;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Date:From:To:CC:Subject:
	 User-Agent:In-Reply-To:References:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ssWr06jJ0Lr5785w7IOyGBrNZXzEqbug/JK3i/rHWSg=;
	b=pDYUTrqgMFFTHSaznW4m4TQh/31QNPuQgSvj7ZMuJY+ux2jRGozhH25xp6jN4hNv1EpG
	 lSwNPpbO3Tmkj8+sQIQfURf5AW0Tq3dEVMudEchy4oG8uG2h7YrEXJLcpI+sIjvfF4QZE
	 b7UaeaarAdrDyZU8o5iCBcivam9KOwyRmiBbt3YqUUk1Ezrm7sDhIwsIFUqY1yWNqEs64
	 KctGH91aNRpVS7/nI9MEpKkuW0t2ViZQn9OFVM+XxD7/4A/Irh1AnAfBODHH64TRvqVt4
	 Ll/1M/etGa7RUJ++y0kRlvRQ1uAEi9QVOPNxODUkQK5gs+r7/XOhxFX0WsB7t4YiazA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=202507r header.b="bFER4/EC";
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=202507e header.b=VxcxMlx7;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0113B606A32C;
	Thu,  3 Dec 2026 13:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0113B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=202507r header.b=bFER4/EC;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=202507e header.b=VxcxMlx7
DKIM-Signature: v=1; a=rsa-sha256; s=202507r; d=mainlining.org; c=relaxed/relaxed;
	h=Message-ID:Subject:To:From:Date; t=1796303035; bh=ssWr06jJ0Lr5785w7IOyGBr
	NZXzEqbug/JK3i/rHWSg=; b=bFER4/ECjdY5N9JCUuuh9pbc1e4sHBwjtpGXTsKrVUGnTkB3xT
	g3Bb0ku9NS7QemBK4B2LynOvZAYYXutlnxLvlYhEdPQxcseE/GrH8fXzYdzdX8BFK2lmWQ8Crks
	PhhMMrGbN+EF2MoTgoCihFQ42GjithfyXQsfuE3tkNZwlLfNaMYF91QyH0+7yqDYbLpGdVOQPro
	Yj/dKfJfwX74NePPdn+asfPI8u78QLJse7vKpRv3w29rBsGUuUIh5tW8ZwcNo2+oJw+eyyR9jKT
	5NhZRR4O24u4OYhXC59ui8Q1rfLjPK5MeufZ9qlOlvp8hT/S6TZAmUgMDHb82GHqYeg==;
DKIM-Signature: v=1; a=ed25519-sha256; s=202507e; d=mainlining.org; c=relaxed/relaxed;
	h=Message-ID:Subject:To:From:Date; t=1796303035; bh=ssWr06jJ0Lr5785w7IOyGBr
	NZXzEqbug/JK3i/rHWSg=; b=VxcxMlx7E8HLwKI+5SpLesf7CAbPctEQF6lrsQisp+HZADFxZi
	aCRDtJ8cn+HErkovnH/98+zpRTW/RteqoSCQ==;
Date: Thu, 03 Dec 2026 16:03:54 +0300
From: Nickolay Goppen <setotau@mainlining.org>
To: Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
CC: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Support for sdm660 remoteproc power domains
User-Agent: Thunderbird for Android
In-Reply-To: <20261114-qcom-sdm660-rproc-pmdomain-v1-0-49fdd9bcafb2@mainlining.org>
References: <20261114-qcom-sdm660-rproc-pmdomain-v1-0-49fdd9bcafb2@mainlining.org>
Message-ID: <2DC6ABD3-CD2B-4D99-88DC-C960EE1EBBC7@mainlining.org>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

Can someone pick these commits?

14 =D0=BD=D0=BE=D1=8F=D0=B1=D1=80=D1=8F 2026=E2=80=AF=D0=B3=2E 22:23:07 GM=
T+03:00, Nickolay Goppen <setotau@mainlining=2Eorg> =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:
>This series adds support for powerdomains for sdm660 remoteprocs=2E
>Currently in debugfs the cx power domain marked as unsupported for=20
>adsp and cdsp although it is assigned to them in the dtsi=2E
>Add support on the driver side=2E
>
>Signed-off-by: Nickolay Goppen <setotau@mainlining=2Eorg>
>---
>Nickolay Goppen (2):
>      remoteproc: qcom: change resource descriptor for sdm660 adsp
>      remoteproc: qcom: Add sdm660 cdsp resource descriptor
>
> drivers/remoteproc/qcom_q6v5_pas=2Ec | 18 ++++++++++++++++--
> 1 file changed, 16 insertions(+), 2 deletions(-)
>---
>base-commit: 84abb955b1015477aa11a96e2f3ac1b938b77f48
>change-id: 20261114-qcom-sdm660-rproc-pmdomain-b13ae9b4f9d0
>
>Best regards,
>-- =20
>Nickolay Goppen <setotau@mainlining=2Eorg>

mainlining
