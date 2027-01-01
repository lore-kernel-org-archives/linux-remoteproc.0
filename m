Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798831458;
	b=MiL4Nz+u6rnmq+tjTRlZiwl69oHvNGt98fyLs+zABxoSntLlQc1mgSyng3Qst05hBY1z
	 TH1J1ee1CFIGP8K+5Zc5xphjpQB+h7DJrbz0E91BRSs7tNo6B+jSaaX528KF8NImfIqPJ
	 zgrBiSIpxOE1FU9Gooqc0F6tIYUVmk6O96Thkz1xDcwqM2k/TE32qi/9f/wFk2RpPh8JK
	 a1nQsrnTzuGuYwbwE688v18+DUOPJWIi2fNXnnnMouq29aKHm7VvAS+S10Nk18mqXRm6J
	 7SNrpUCLmx/IaOPvBCK80jhVEXEFRykkNPDGHSppi7Lid4y4RwXR7YRLK2FN6EZorGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831458;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=gdOLaYw5+7mm2J+JcIgJaAM4TBK9XQj7LvhITVsnhb0=;
	b=hNm2qh/TBHpF01GqXSwA7zgb0m4HJGhvSSwxekZo1IFniAahFIPskWpR8wqZyv4plk30
	 XAU+kTFdMJOd/7JxrcDmTDFz0r9GMN7mu+pkOeS2XVJevtfakmZgafFx2TXr8mMziMrPD
	 5ifsvUzxSSUCksBHzREhXCoVszFmxeo8wgcMN0cYcB3T8S4zjT9Ye3E4AJHFPhD1JcC7b
	 LWaz22yMjdPiUTIuUXKmmMUiR5Uc20cTpvn8ZRoYE7azcBSJnF4RMunps6ZNMs8kuKJGh
	 mK2sVGcP56fvGMcSNFHqp62bCFlOiuVWaoQCHgI50NfMCL6zWV/zRkrrAips5n8fk3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=WTM2mXvT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
Received: from sender-op-o13.zoho.eu (sender-op-o13.zoho.eu [136.143.169.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62161606A684;
	Fri,  1 Jan 2027 19:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62161606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=WTM2mXvT
ARC-Seal: i=1; a=rsa-sha256; t=1798831433; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=hHFNvEFtpJXCSYp8KODJzs7WNXqVXBKs9jMrx/Jd0IsHi0rP1ESLRlIRWrQLX07r5xgP9jNS22nzIdzdAvHOcSWNhUrk3S3Z2Zyl87x+sXFd4f5Yw0j2/DUccGazv3c41KT4uuQH1rPqph7IFiTNl7qOHRU5aNjupYbixiqbrMo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798831433; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=gdOLaYw5+7mm2J+JcIgJaAM4TBK9XQj7LvhITVsnhb0=; 
	b=SsYoGN1mlaoPcm15XIkb+0ZhhtLbAkxHPBKfM2cWn0YBJ4fkEQM68lmYIXScAbMPzldHTe48eBeNdmCLnoU0jDEXeHMfJp3MQk3Xnp0CWHfGlbTXYCiR/ZTJ3a/BvSdg4E3qKoyypSOVcRKF2sZ0cCR03UwqZJ5fXxqaY0hyW4E=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=WTM2mXvTe/PBOv02cNEWWLmOpnXIYcUT+l2xyTGQiA0wTcVJSBH0Rb2Wyp1HL5M0GBDYci4GEQ7Qz/aHVkIPwYVxU/5s4AbvqcHs4RSMrVg4UIfbBZS2oXfjsjRwFd358r2v09GatRRdwXVFX4KtJSzc00P6rMX7kXtV3nmU604=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=gdOLaYw5+7mm2J+JcIgJaAM4TBK9XQj7LvhITVsnhb0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798831431955189.38550097447353;
	Fri, 1 Jan 2027 20:23:51 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: dakr@kernel.org
Cc: andersson@kernel.org,
	mathieu.poirier@linaro.org,
	u.kleine-koenig@baylibre.com,
	arnaud.pouliquen@foss.st.com,
	linux-remoteproc@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rpmsg: char: Allow binding through driver_override
Date: Fri,  1 Jan 2027 19:23:44 +0000
Message-ID: <20270101192344.315274-1-luciano@lucianonery.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231171110.2525864-1-dakr@kernel.org>
References: <20261231171110.2525864-1-dakr@kernel.org>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

Thanks for applying it and for teaching me, im new so i appreciate the help.

Luciano
