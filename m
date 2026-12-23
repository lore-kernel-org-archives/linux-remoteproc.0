Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030895;
	b=qiM2hfR4ZTgpGvyGTRij2dBTO9y1mPO7iCrxtvHRy6lR6M876EzHXGmUwRoNGcNSWQG8
	 AsHeD96TYaQZMsq+ObrxyE7IYO8J2lzOPg4s4WURXkU0D9f5zblJfAMHxpTPFEBCvVM+o
	 M1lTTZ2SAyb3Cv7qmfDb/ebisO7du8pOjxqcGyq/QXAVTSfQc6TneooSlng/Tx07pf4uH
	 0Wz0pKVnsuGRD1QVeMSJBZ4+bTmbCaPNEYqFAlI/MZ+vfUYRTqTk++DGujs4eYIDRYzxr
	 DQaWLtnLxOuzJCqhY8b3TVYcWaMsoNqvpt3vdJhYsIrnfoUJykOtxg6dg/Whcqh/WEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KsDhx65yxg2yDTqYlvQ0kEM9g8I6xEw16crboBxS4P0=;
	b=HOgMyfsdCPtWS8c5cifCYwdoHjnaiRs6V/fZP6pikoohQuYXOjUh+sQLIFTIAyu6za4m
	 BWrkyn2IAcWsEwVbOAsKWyUWxtR+i7I/g4uV6Ji05fUpqP5fpm+UCtY0G0xU1G43pjOP+
	 hTn3FMZnhUdlECZm77coVZFfWKL68sYhL1+KBa6lqxr4vDTgcw/mXJGMIfKTuRCRWeh6w
	 bCEIfnc7QSC0XUyeFLkHyUOjABTjidlm7ghD9E1zXgCqMIzlKnF11YPaAmGvnE+vgaozS
	 KtBKuB7OtSVNaqBO9KGB2ugBbwiwIU06x2VzlKEoSGoqP5hukt9PtqJaeBUN8X1cUnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YV5T54pE;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88F8606A31F
	for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 13:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E88F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YV5T54pE
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c599178442fso280680066b.2
        for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 05:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798030893; x=1798635693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KsDhx65yxg2yDTqYlvQ0kEM9g8I6xEw16crboBxS4P0=;
        b=YV5T54pEPQCBDMOwYLNwbx8n5WQHCkRDiZY9/9XTEZFgXgZL0Ctlqe8QqFP1jJ4ciN
         r23acGuYUjJ5qdusFrbN4pOVETgriivM7e3ETsPSmhItCRevGRBHknfvEk4AB7XX2EPf
         yR+654BxBZTp1kFAvNCfmb+SQpiOAnylwYQqcfat5yvH00WR+w/99eHiY6qn+GbFeO7u
         ovlD8rjfgV9WIA4K7+EmGuXE6rLyghkMPmgusNJ+DyHDYIUbu6UOjM3ZFmdRXnJHtCbG
         is2WI6fuXUWIX8SNu7TmK4bPbQwGNi50rJrAGP/hOECeDXx/kWx4lYB6FT5Eo+1P8IzI
         4K3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030893; x=1798635693;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KsDhx65yxg2yDTqYlvQ0kEM9g8I6xEw16crboBxS4P0=;
        b=foPSF6gR6EAstnu6102BzlrQtp2zrgIjS3KVpNgll/z0mVP0vUJPhQB/vwx7kyyZZK
         Cq1DOrpBEB8nD9hX1+3RXEdFBELPxyKlyrYfqWK/ic369MDp+rJJpFJI3YESb5C0d42a
         EW71DmPI1886DpElwF0PMtiU+3Gvb5Wa3RdeTpbvIwiZCauXWvKkRQnIC2piB1eMeydc
         RL8gIeycBiQZoqw16wauKxnqJ8yub6LfWLdn/ez+ZGq/LyOAIJBZrC57iIyUiP3XeApU
         Xm/IPloIDsRwGFg6G9/d/gw0czkAzKTP0FHxh9q596XQWIoRrRmMi/A4t/4VFF8QZsZQ
         Litw==
X-Forwarded-Encrypted: i=1; AL+hErHvG5iFTQrlHGVaRecWUHlMS0rHndOpQBwUTgv6L8cITkjvoIXo5wMcmkc0Bk1HPz7PwNjK+mZ/eSfVQzWKDV2F@vger.kernel.org
X-Gm-Message-State: AB4q+uHlCbrGH18cOPS8t6K8H18E81NJXSo6IYxEG8zbP8ErOwriE964
	C5dHjpyMygc5DICLt9K6d6eOJm4PgD7dG0UH+Papiv/v429tdelv/yBoLWaN6un3+A==
X-Gm-Gg: AZFdTZcOpH8jmfeBSWWl6a4Wvz2HF4oAF0fZnyXaWamUXa280mVYswFkPM1aywNxNwJ
	drQnIgsMXYOire6N3P8SrYJ7ofcxDVVb3WGfhEq6xd/5xW1CWgIv0DmcGKWgJdn6V4ol6LyiEYa
	MUZRi7nPAiEc/rRBKz5X6U3Twc19qsI7KkznH8rx8IUMM8xZdqSqhn/YWr4ytAiKy/JaE4PyIDQ
	mNzyF8GrOL4vd2KfVTG217v7pjYr9ksl36n94Qr32a62qGAd/UzMfrH+vpwlv2cR3Q6Jmq23Jjg
	Ki5ImK+NZdKVPcneSnAwKKo1AnyDQjQr3L12Q/+ft9CPKz5MOu5HfukYy9KAU/qSiM6SA9UEfYU
	o1Eg/keMgFIaS/wDg7C6FW1ZwnKmeOLM5hDXOvjd/Ns4DugJfWuNvGhUgVatugFG5Qwa8ULKyO0
	LCdN8mW3lxaIEpudFG0p5qEtvXbvBhapBZxVEpNjC2APBgFgcQek12/bThM8ARFid8ClWeZD/Uv
	TO6AMMAg/6746/2xWzzHodFJFe8k/AOVvwFZaz0bFortXLH4xbWHagN4JdUlk4fgparTmndc1Gp
	2qWRSxAyP+lpHNccN45flgu0PEYK+5Wh6chMjdMIkdvVvOCds6wZs34nep3h1hm0TwNPJ1GSW9O
	/yysY7NSmiVRphvUsBuioHBZZS4Tytm1YxYq9JywAKqPAUOyzQ588eXgWuuIKiBaq6/UzCLLn7d
	/145AB9w00jZBuAdamlhjIZmSwr11h63zjjAuawiMUpLLn3a1yAnzkXI12knSh+S53BCMkZIn5d
	u9Wf9AxGv0N/FVjZ7NbX52qkzWb42eS0kpqf+D+Phtd20NJm2IjFOuFkbiITrnrY6T/E91Xnf56
	+Z93HtDHF7Oc4Kro5i2HMDgHuHHpu2IVTQ==
X-Received: by 2002:a17:907:8690:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c59ea818b89mr402068966b.18.1798030893253;
        Wed, 23 Dec 2026 05:01:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cc84csm325443666b.27.2026.12.23.05.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:01:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: varadarajan.narayanan@oss.qualcomm.com
Cc: andersson@kernel.org,
	konradybcio@kernel.org,
	mathieu.poirier@linaro.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	manikanta.mylavarapu@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	gokul.sriram.p@oss.qualcomm.com,
	george.moussalem@outlook.com,
	dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH v14 3/9] remoteproc: qcom: add hexagon based WCSS secure PIL driver
Date: Wed, 23 Dec 2026 14:01:31 +0100
Message-ID: <20261223130131.314891-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
References: <20260803-rproc-v14-0-a1f87b0b0ad2@oss.qualcomm.com> <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Aug 03, 2026 at 04:16:09PM +0530, Varadarajan Narayanan wrote:
> +	if (!segment->io_ptr)
> +		segment->io_ptr = ioremap_wc(segment->da, segment->size);
[ ... ]
> +	if (offset + size <= segment->size) {
> +		memcpy_fromio(dest, segment->io_ptr + offset, size);
> +	} else {
> +		iounmap(segment->io_ptr);
> +		segment->io_ptr = NULL;
> +	}

The remoteproc core never asks for more than the segment holds, so the
else branch does not run and every dump leaks one mapping per segment.
When ioremap_wc() fails, dest goes into the dump unwritten. Mapping
each chunk on its own fixes both, and io_ptr can go away:

	void __iomem *ptr = ioremap_wc(segment->da + offset, size);

	if (!ptr) {
		memset(dest, 0xff, size);
		return;
	}
	memcpy_fromio(dest, ptr, size);
	iounmap(ptr);

> +	const struct wcss_data *desc = of_device_get_match_data(&pdev->dev);

This is NULL for a device bound through driver_override whose node has
a firmware-name but none of the compatibles, and desc->ss_name then
oopses. Returning -EINVAL for !desc avoids that.

> +	ret = devm_rproc_add(&pdev->dev, rproc);
[ ... ]
> +	qcom_remove_ssr_subdev(rproc, &wcss->ssr_subdev);
> +	qcom_remove_glink_subdev(rproc, &wcss->glink_subdev);

rproc_del() runs from devres, after wcss_sec_remove() took both
subdevices off the list. Its shutdown then stops neither of them: the
glink edge stays registered and the SSR notifiers are not called.
rproc_add() here and rproc_del() as the first call in wcss_sec_remove()
fix it, as in qcom_q6v5_pas.c.

Julius
