Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419038;
	b=fn13NXIU5pMUIlsfsVFmJfL2rnlLDzAczKfaB2+XjW2CxjgSergWVqWqM+8z0GTa3QAf
	 b/Q6dO/FIYnik650Ik6APx5U11iVLpU4/zBmtYeA1HU+O0t/hmi4/BJVbQNYIHnmCAFxl
	 WMZ7WcW1cc9Bc6xlUqHpZl3rZmhCPyRf+a6EbQ4Nk0F+RiJ1IaOskikYMHxJUNnshgq4H
	 7hN+6OOIPv1/4JkQdtsdkLdY8ARMmFVz9oXYZVg2wM5m4Eh+6vsm2VsQhbvXeMnIFH7vB
	 zY5qRxaiUiqgqDbRL8QrDtjd2wAf43qGBdVf23JtkP3c6W0LaKIiI5hN1CAl/NF5vGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419038;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HpjkXMv1/o2wYRIFAiD/m+aqlBlndECDFQhQvGPRzqI=;
	b=q+zsQSkVW/ZAEOr4xk6uvR3tx0NDt8QeEXR4o6ho1SJJVpXQJfAlaugHH4ki0+1sPrVw
	 rxeEnT+E++3iYBIB4vRfLjhkxKiMM2ef9slo5fMvo0K8IdJ5jCz/ZuYJsiZGH6CgV25ZX
	 EuTDvmoxkYkNKOl2MkgrRtcV3I6JTR1iI7dFmnMVH3vM3DxOV0F3bw1a9Ff0/PuYtLyr8
	 eIdlPr6WrS1Dm89r4vOdUw7xGPBzXjLMTZdQ8UMPO9kbxZPY29qqXt14MrL2ShG05+3ah
	 56lKg1dDjxtwnj7mL1SM7c3Y3NByQagEgZwn3kGauauv2v8U71uCqsC/PzA38cT9bxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3nPAgV2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0146F606A31F;
	Wed, 16 Dec 2026 11:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3nPAgV2
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 51E6C1F00936;
	Wed, 16 Dec 2026 11:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419037;
	bh=HpjkXMv1/o2wYRIFAiD/m+aqlBlndECDFQhQvGPRzqI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b3nPAgV2AEHY74GHBW1CMiEDrJdNhE85HJs8u3iijsJGHt3F5y353jOe3o1BlMmI7
	 zYEGgIoDu97kp7/i58sjPS1los6zahDDWw2XiX9Kb2wUVWeZZ/A1ogZnBMrDjl/Gqn
	 FPAHXJYfmPINtjhBP3fJ9zymnOZlkcUjXN5vvHyW1+raDowcnt5zX7Cj/KNAeE5JQ9
	 w8UfxtEwFvedMqNlSm8ryhNiBSS524S3XEq3Ev+fuPhikMstDP9D/BcyYPIDTGrewF
	 akQ9++Hc2eZB46eh1tfSIX4GmiSIYOk28AmT6jLVGld44f4voEYzBXsbEYVv4Zo2U3
	 iOItgkGdI796Q==
Date: Wed, 16 Dec 2026 12:03:54 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shengchao.guo@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: remoteproc: qcom,nord-pas: document the
 Seca DSPs
Message-ID: <jlzqxqjn2endcewlkcr6h76v6r7ldwjgljcwwfcv7weucsvbcc@nb2dh47g7ee5>
References: <20261214-seca-dsp-v1-1-e94f74fb6a3c@oss.qualcomm.com>
 <179741089317.18224.8199404523468949900.b4-reply@b4>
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
In-Reply-To: <179741089317.18224.8199404523468949900.b4-reply@b4>

On Wed, Dec 16, 2026 at 09:48:13AM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-14 16:42 +0100, Bartosz Golaszewski wrote:
> > Seca keeps the Nord ADSP and the first two NSPs with the same registers,
> 
> "Seca SoC"
>

Gah, I sent out v2 before having seen this. :/ I hope this is not a
showstopper.

Bart
