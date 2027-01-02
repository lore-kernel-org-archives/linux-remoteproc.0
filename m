Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885558;
	b=432eZCUoPm0euPnMUHsDWKgoYxLpyl0IRIaTzKkiDhX5vUXbiZ7+EEpJ5BMSxC0KaWSa
	 +FgbK+8KeOFEOh7X1u10H+/+z54YE4XG615F30GnwJqQqOwcSGSeFAkdN+4aLbOl1LMSy
	 pi+g1icogcv9Uyw7ZmrZeoAQF3yMcSot352BlRzn19i2voccE1JhgdF/1Ul/yNo7q1kIx
	 DKiGIzUAOGTpPj4GLY9jVoF67rCwdR7FOD7QTdCoQGBJtPOaPapmxHOIQzZ+APSZagicG
	 6qgDnwd7JgsFTl8Ww4qZYlnpomm8/+lxBYnE3lTRFkuaPtvF+ge4nynaQL0MtDIZoCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IG6AE0IO5XTm8eF8iraFXJnZz8WZMQP8DUdOYJnUgnQ=;
	b=rbQRwgEBYvMA0rdvRNT8NscCvwgxe/r8R3w9oLjjMOQH2yoIMc6VHPF60Ghf1n3EqyEQ
	 IRMVmP7hIk3Yvf1qyFUwRnJ1Hh/MLYg63JlYVAa81D0r5JSMaiXuKLsQDqgbgSDHRbzda
	 bvJ4Ml7+86d4ymAgivHH+GsxFfXGm8dcAjX2a1R03sfLBufUteXkpBbeF3juKd//H+FrF
	 t0MWzb6ajf2ySliE0ntNCV72Q9i80SjBRL+Dg1aTkRuQKGclFLZWS//dGfBlMfhRYv9Gf
	 Rnc80511iiYbU4pcvgEyTqfrYj6AJDBwx3fMTpIuTwPko132Yp8ed5P+ONqVDmCNhag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlC9hwcj;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A40606A31F
	for <linux-remoteproc@vger.kernel.org>; Sat,  2 Jan 2027 10:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlC9hwcj
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso84932035e9.0
        for <linux-remoteproc@vger.kernel.org>; Sat, 02 Jan 2027 02:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798885556; x=1799490356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IG6AE0IO5XTm8eF8iraFXJnZz8WZMQP8DUdOYJnUgnQ=;
        b=WlC9hwcjowUtVZ3iPZ+/E5zuMMsjcEHYLxYAzXTO1dG5yBpk8F/Vm+ry4Rh+tB9ivS
         7Ua1VRSWVp8vJbWzxcCUs4+ZbgAaBPoD3WBC9GbZZ3i20Rq+BGh9XXTVCWR5Mpm99kQi
         oiAE3Bh7OiVJWdTgtymVNSGuUG8I7BeJMP3raErtOD/Wi01SDsy3uuff9fQkU00/BJhe
         5RCaR38+zK64Kq4im+l5XJm/5FSO7GhYiJy2Qmd0dryXdAB6/QrnawzqlHP/CwabTGf7
         oA+lCj+3y3Si8UXSIX+FpljTEH5kdxN24D0jjIm+FesFQR6bMVi/SNznPc8vEnfM2oc5
         XgVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798885556; x=1799490356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IG6AE0IO5XTm8eF8iraFXJnZz8WZMQP8DUdOYJnUgnQ=;
        b=JkZrYZTIVCFs1ByS0h1RTxk/iWrsJ69bgj415C2w8ObPubyBIwezrP7E0SgWNzDUus
         pGnx2Fu6l/zDAka8w2XNVWguJTnIVGgONu3nnuubSlzuoHzBn9zL4BWvMFDY34rzaC6H
         Q/lu8zyEGkLeEZLChxtXxMOogGtg+PDKtweUHBFiL3wM8E5E3Lh/tPAlMiFBBpeVgMnd
         6HS2VyoUfe2iEZ9LnOKtOfWL9oBeB/jauuhB3de28BidmHrqNLIaw+zmHby+ZpXKGrHX
         TJWlTHBavz8N5y0n9aqwexp4FXgw3dxRHYL0zN2+wAaUMlrIgzkLOMPGTdmkdRXFApgs
         gMuw==
X-Forwarded-Encrypted: i=1; AL+hErGJvsp0/CUS+7pH2wsZrOcjAqwj6SWErSuNj2Nyc9glI4bf/9dkyz/Iu16+swc+pGFYqeNXq6dfvuo7mv6VoAt4@vger.kernel.org
X-Gm-Message-State: AB4q+uHWctzHs1J839kodWGVYUME/RzyZpJZvsk3miqV4nmnDVSe4hEw
	r0RT3lOEiaXaTTeSYC/MEHD3iIP/9E/GBBWIwYy2cIhs843cRyMDSCMD
X-Gm-Gg: AZFdTZef/AT5HTf901i2MIcMgatWhajj6n/mIkljzY3kG6OONZkvUC1jVEee9RbJ5il
	7ca9QeIb7TeTfAxCMCc7UX1ywoirg/xH35OEsuY/cyHXMg+QqWujdcBNPq0/IuVlx1zMdU/ZQwS
	7VVyvOsERIm7wXtSl/nYdyzzXgBZWFJ4adoOkeYCuAoM0gBMgeaT4KRXqOSMzyC5tZ2qkPw69A3
	yvlf3l4/G9UhzWKI0FFnWFS7tEAnpHb9oDKPasfbN4UFLHfXKwLPQmXzYy4zgC8TKs7A0T4rp7t
	dFrotTJT9sbkcqTTXqwGUVHQipRc1oD0z4hcwjK2sWiSypsmK2+2X3N9w9PzTgie5wV1REiqHVi
	AaUov2GlpIif5eQ3eP4RFwfO+PPHsUkyGucBz59ow2tCoXMqBRtqJHMKcFCGNAg3Hpod2J1f5Nr
	PEvDzE43VqV4J4SxKH+NAAeGouzur+7SC5zIIMSnwwA7kXn+AuXW4Jk8Q/SlsKZFlL8Dad43ANh
	a+sI3eKXYHmCRQM1W3KMlmE5ukwZCs09UtwLjYGPPTwC0VtLS4wWKgYklm1Ax5QAc4jNIyN6Vxs
	AO30IQHFIPiL56AE7+K1wiW4ud8EqQ4L4AhBgIKqng/3PZZmaIce+xjFsNZuxNsvUuVPC8cstUL
	E2Glt
X-Received: by 2002:a05:600c:4688:b0:4bd:b775:74f7 with SMTP id 5b1f17b1804b1-4bdcf8b94ecmr556665635e9.5.1798885556120;
        Sat, 02 Jan 2027 02:25:56 -0800 (PST)
Received: from localhost (83-131-181-150.adsl.net.t-com.hr. [83.131.181.150])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1128393645e9.9.2027.01.02.02.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:25:55 -0800 (PST)
From: Dmitry Sinyavin <sinyavin@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Jakub Kicinski <kuba@kernel.org>,
	Hongyan Xu <getshell@seu.edu.cn>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Andy Gross <agross@codeaurora.org>,
	Stephan Gerhold <stephan@gerhold.net>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-arm-msm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	dmaengine@vger.kernel.org,
	netdev@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] net: wwan: qcom_bam_dmux: Don't resubmit RX buffers during power off
Date: Sat,  2 Jan 2027 11:25:55 +0100
Message-ID: <20270102102555.797795-1-sinyavin@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230174350.2788224-1-kuba@kernel.org>
References: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com> <20261222-wwan-fix-remove-abba-v1-3-b46ee0968956@oss.qualcomm.com> <20261230174350.2788224-1-kuba@kernel.org>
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

Hi Loic,

I've been working on BAM-DMUX packet accounting and independently ran
into some of the lifetime issues discussed here.

I have local patches for deferred TX error handling, netdev registration
work during removal, and TX runtime PM reference balancing on removal.
I've tested them on an MDM9607-based ZTE MF283V, together with a
device_synchronize implementation equivalent to patch 2/3.

I'd be happy to test patches 2/3 and 3/3 on this hardware.

Are you planning to address the remaining removal issues in your next
revision? I'd like to avoid duplicating work.

I also plan to submit the deferred TX error handling fix separately, as
it affects normal operation when runtime resume or DMA descriptor
preparation fails.

Thanks,
Dmitry
