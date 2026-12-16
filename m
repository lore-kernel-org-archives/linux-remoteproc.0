Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452679;
	b=UBpQTZ0pbTAH107lNF1kx9OlsQqUfPlOlItux6+26jtU5W4YJhayWVBurCHQxNAJhjcs
	 V4IPY+uvndn9W08oHQsbLSg/Ywo/wLvYDft1lxvM01pqD1JLUuLCeI6IE5YvYFp+v3mwP
	 R+F3/Cdwe1w2sVYiRQogRGAEPUQsVDr6BTqaDMdv2NvpV+7ljy4WKtbnO1c2vjSgp97FB
	 C6rZEH3phnmkJkW3nj4sbJE0RHDHDIp5xIlKW4/E2QdxqtsZYYqCWQWV6gI7eNRTb+pgG
	 wqL8JLxp/Ge7gYcqUJ+wfIFQGMQZy1nYhf5kupoXlWGKSRgsS589OvUnPeHzlY8QLdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452679;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7IU1bavushGn54J4cpnOtNrCyLFemSXo9M4b2UeZom4=;
	b=lFcIxXRiY8H7O+LZ/Wtt3Tbr8PnPW2TgKVPXpMWtzyPCfSZIcvlOxyrsOs6aiGWQVS3g
	 YoaM53VHiUbOrUjmAVoRF2zb4OJjIp6qSafPV2hUuOckCst5OSMc5f4EuaJsnby/mrcVY
	 eTcmWH7aGL6AC8I5QBdsk24xaJcPBKgWwYxgZBkQE+SjMWaRg5Nw3re7o5Zk7UbVqjC3b
	 t24hLuJRoaHDfK3LMXRWeCgytXAhjoDwPC6vtl93bFmh+Ybm1qkKQPv9W2NfNRCTuVt/J
	 Y3OcPw3uEXNde4QsdzesDjFObJm4ckxGudbdz/yyGYtQWgGX0H3Fai1fR2PBuYU2L2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVEhsx87;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB186606A339;
	Wed, 16 Dec 2026 20:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVEhsx87
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85531F00936;
	Wed, 16 Dec 2026 20:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452679;
	bh=7IU1bavushGn54J4cpnOtNrCyLFemSXo9M4b2UeZom4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aVEhsx87NbwroItbMqxVrS7YOC4ExmiLqT5UBsG+vYLaAdmJx/DO9FP3yFsKXOa/g
	 PO9dhqBUfGoUs6Sa5rhLb2DFRZ4I3jDRgjDfG+Hc+e7G+aD5jHxDHIb33JFQPhpKBs
	 W42ZX1QgHc/EqpVr4mm+Fsy7rfoOOjopn9EzYEQ4Jlgzdln9x8y1HOaRERU0K5P42O
	 J9v5lv3mV/Voy21uqTdm2GsXQpTjBBuOGu9enDw3ii8VO5sgB6T//Zw2fuKWDKGtAa
	 brYQP4Np3GtQBwOG3xrOvfaRC5pNTrzHdyWnL7/OQrJKnyuh5QRgeXMsRVTWrgK054
	 iMCM8U3le+d+g==
Date: Wed, 16 Dec 2026 14:24:37 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Hari Nagalla <hnagalla@ti.com>
Cc: andersson@kernel.org, linux-remoteproc@vger.kernel.org,
	mathieu.poirier@linaro.org, conor+dt@kernel.org, krzk+dt@kernel.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: remoteproc: ti,k3-r5f-rproc: Clarify AM64x
 Single-CPU mode requirements
Message-ID: <179745267710.4075335.10820246579927174328.robh@kernel.org>
References: <20261207091133.2114692-1-hnagalla@ti.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207091133.2114692-1-hnagalla@ti.com>


On Mon, 07 Dec 2026 03:11:33 -0600, Hari Nagalla wrote:
> Improve documentation clarity for the mboxes and memory-region properties
> by explicitly mentioning AM64x Single-CPU mode in R5F Core0 configuration.
> 
> The updated comment specifies that these properties are mandatory for R5F
> Core0 in LockStep, Split, and Single-CPU modes, while for R5F Core1 they
> are only mandatory in Split mode and unused in LockStep and single-CPU modes.
> 
> Signed-off-by: Hari Nagalla <hnagalla@ti.com>
> ---
>  .../devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml    | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

