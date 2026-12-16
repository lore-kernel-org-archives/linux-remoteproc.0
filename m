Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420808;
	b=FwWuaGU2a+4Ar1vcybJz0wgvydZFrqsLJmPMrZOldFsrW4FaAavnoCgpDqXQJT031Waa
	 CRtpbbXtH98IcH/MuMus0ebYDdyz9Wjz942g0VP757hIbuy1UtzTFII6Z1ySOhygTDnLQ
	 C4FOgTzEj8ZEgWLQ15BQiPWd3FSjP/tLNhtiOu3vG9G0h7PvWaPPeI74dQXAMehRp1W2s
	 Y2KH0WJR1DtjmPrlKOQUTjBjb1ctLdXOfPrzDl1IC6nBwtbc3BEjGiFdpQseT1bAxQDQt
	 29Izd2jzkqR2d8sYvmoxHvT7u3vvTPPfTZ/gW3SOuKfQsjsqBn9oEVPvb+m9wmxhXvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420808;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9yIa/TFn4bVj4wlRBHlip4wO1dFdGL8Ik6vMqBSCwgE=;
	b=UiaDsZaXjw9tyEafOMJaFQL2SLEej+prT0bzGdYswgdVQCFFrJ0ZQE4/O5oUDBgDoppp
	 ErM92PnWIIQC3/uH71lwWZVj6xHUAVeX6qyzMXSM6u77FsDD/63ErET3CG4jdQ9PXBIqe
	 O+pHc/TWJ2xg6umW6g0GAepC752QLZ3SU4poSlCsyX9g1ZdPnJODy6AvtNhUJszDfkwjh
	 05jJ9DmAD2968wE1tswdCuvOfTg4k7y+t8yFLbUPDATFNnzn8pzD3BTSYcyvK3wHnA75k
	 H2vVg6WJtynYSIpOjZfRqD8l9e1ZH2D/hspn4ttO56uHnzUMRAfJUNHtJMNsnCAO3Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cezoApkO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8B573606A31D;
	Wed, 16 Dec 2026 11:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cezoApkO
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6B8521F00936;
	Wed, 16 Dec 2026 11:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420808;
	bh=9yIa/TFn4bVj4wlRBHlip4wO1dFdGL8Ik6vMqBSCwgE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cezoApkOz15uXBtqD+3MtHxtpFR1FrPrvrnv4qDQ95qqIqCagCKjfeuK4QD925gle
	 t0ir2aPRRGB8GaEG/UbHWuS0Jv9JCz37wCs1RPIcjzpvH7UBosz+XjYLOITivDC7rb
	 UlTC1R52zCFq51fsEMxBcF7zG1mhGZVVsBF2ZVWQDWqKk1umKT6EPy1uHyTz9ZjYvO
	 NcYUGmNenaN3tP4f46BsH0zSmiJ0FW8X4gedtensOwGflX0IS+cMSKTTMLrmxcn4Go
	 3wvXjHBNTp9nMCoq8+C+jm3fcgw1hOB+H4KSbmjsxVmuTv6AkAnIDq43gxe2YtxJ+c
	 VkMsowkzCAtNA==
Date: Wed, 16 Dec 2026 12:33:24 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Shawn Guo <shengchao.guo@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
	devicetree@vger.kernel.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2] dt-bindings: remoteproc: qcom,nord-pas: document the
 Seca DSPs
Message-ID: <gkp6ogzqsoep3dkoljisc6ht3mncz42pcttkf634axqskl2ia3@7gnhyc4rzxsq>
References: <20261216-seca-dsp-v2-1-25b78e85a4a7@oss.qualcomm.com>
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
In-Reply-To: <20261216-seca-dsp-v2-1-25b78e85a4a7@oss.qualcomm.com>

On Wed, Dec 16, 2026 at 11:58:20AM +0100, Bartosz Golaszewski wrote:
> Seca keeps the Nord ADSP and the first two NSPs with the same registers,
> interrupts, power domains and memory regions.
> 
> Document them with the Nord compatibles as fallback.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Please disregard it, I'll need to fix up Nord first.

Bartosz
